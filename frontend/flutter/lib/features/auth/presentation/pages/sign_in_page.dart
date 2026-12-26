import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:oncare/app/router/routes.dart';
import 'package:oncare/core/config/app_config.dart';
import 'package:oncare/features/account/presentation/first_run_route.dart';
import 'package:oncare/features/auth/domain/social_login_rejection.dart';
import 'package:oncare/features/auth/presentation/auth_input_error_text.dart';
import 'package:oncare/features/auth/presentation/controllers/session_controller.dart';
import 'package:oncare/features/auth/presentation/demo_site_entry.dart';
import 'package:oncare/features/auth/presentation/member_social_login.dart';
import 'package:oncare/features/auth/presentation/sign_in_failure.dart';
import 'package:oncare/features/auth/presentation/trainer_web_address.dart';
import 'package:oncare/gen/l10n/app_localizations.dart';
import 'package:oncare_social_login/oncare_social_login.dart';
import 'package:oncare_ui/oncare_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// 로그인 화면 로고의 한 변. 인증 틀 안에서 가장 먼저 눈에 드는 그림이다.
const double _kLogoSize = 128;

/// 로그인 화면에서 형식을 검사하는 칸.
enum _Field { email, password }

/// 로그인 화면 — 이메일/비밀번호 로그인 + 소셜 로그인.
///
/// 로그인 없이 들어가는 `체험하기` 진입은 [AppConfig.showDemoEntry] 로 감춰
/// 두었다(#1526). `--dart-define=SHOW_DEMO_ENTRY=true` 로 빌드하면 화면 맨 아래에
/// 뜬다 — 데모 배포가 그렇게 빌드한다(#3423, #3432). 운영 웹 빌드는 대신
/// `DEMO_SITE_URL` 을 받아 같은 버튼이 둘러보기 데모 사이트로 옮긴다(#3437).
class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  /// 칸 아래 오류 문구. 첫 제출 전에는 숨기고, 오류를 보인 칸은 입력하는 대로
  /// 다시 검사한다(#1784).
  late final AppFieldErrors<_Field> _errors = AppFieldErrors<_Field>(_check);

  /// 웹 구글 버튼(GIS)의 로그인 결과. 버튼은 구글이 그리므로 결과만 받는다(#330).
  StreamSubscription<SocialSignInResult>? _googleWeb;

  @override
  void initState() {
    super.initState();
    _googleWeb = ref
        .read(memberSocialLoginProvider)
        .googleWebResults()
        .listen(_onGoogleWebResult);
    // 실행 중 세션이 만료되어 이 화면으로 왔다면 한 번 알린다(#1546). 알리지
    // 않으면 쓰던 화면이 이유 없이 로그인 폼으로 바뀐 것처럼 보인다.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final StateController<bool> notice = ref.read(
        sessionExpiredNoticeProvider.notifier,
      );
      if (!notice.state) return;
      notice.state = false;
      showAppToast(context, AppLocalizations.of(context).authSessionExpired);
    });
  }

  @override
  void dispose() {
    unawaited(_googleWeb?.cancel());
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  /// 칸의 지금 값에 대한 오류 문구. 비밀번호는 비었는지만 본다 — 가입 규칙을
  /// 여기서도 걸면 규칙 이전에 만든 계정이 로그인에서 막힌다(#1784).
  String? _check(_Field field) =>
      authInputErrorText(AppLocalizations.of(context), switch (field) {
        _Field.email => AppInputRules.email(_email.text),
        _Field.password => AppInputRules.signInPassword(_password.text),
      });

  /// 오류를 보인 칸이 있을 때만 입력마다 다시 그려 문구가 값을 따라가게 한다.
  void _onEdited(String _) {
    if (_errors.isWatching) setState(() {});
  }

  /// 체험하기. 데모 사이트 주소([demoSite])가 있으면(운영 웹 빌드) 같은 탭에서
  /// 그리로 옮긴다 — 운영 서버에는 데모 폴백이 없어 앱 안 데모가 비기 때문이다
  /// (#3437). 없으면 지금처럼 이 앱 안에서 데모로 들어간다.
  void _enterDemo(Uri? demoSite) {
    if (demoSite != null) {
      unawaited(ref.read(demoSiteLauncherProvider)(demoSite));
      return;
    }
    ref.read(sessionControllerProvider.notifier).enterDemo();
    context.go(AppRoutes.dashboard);
  }

  Future<void> _login() async {
    if (_loading) return;
    final AppLocalizations l = AppLocalizations.of(context);
    // 틀린 칸이 하나라도 있으면 요청을 보내지 않고 칸 아래에 알린다.
    if (!_errors.validate(_Field.values)) {
      setState(() {});
      return;
    }
    final email = _email.text.trim();
    final password = _password.text;
    // 로그인에 성공하면 라우터의 세션 가드가 이 화면을 그 자리에서 대시보드로
    // 갈아 치운다. 그 뒤에도 갈 곳을 정하고 옮길 수 있도록, 위젯에 매인 것이
    // 아닌 라우터·컨테이너를 먼저 붙들어 둔다(#1927).
    // 라우터가 없는 자리(위젯 하나만 띄우는 테스트)에서는 옮길 곳도 없다.
    final GoRouter? router = GoRouter.maybeOf(context);
    final ProviderContainer container = ProviderScope.containerOf(
      context,
      listen: false,
    );
    setState(() => _loading = true);
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .login(email: email, password: password);
      // 서버가 받아 준 자격 증명만 기기·브라우저 비밀번호 저장으로 넘긴다
      // (#2295). 성공하면 세션 가드가 곧 이 화면을 걷어 내므로 다음 await
      // 전에 알린다 — 실패한 경로는 여기를 지나지 않는다.
      TextInput.finishAutofillContext();
      // 첫 설정을 아직 안 한 회원**만** 옮긴다(#1927). 로그인에 성공하면 라우터의
      // 세션 가드가 이미 홈으로 보내 두었으므로, 홈으로 한 번 더 `go` 하면
      // 탭 껍데기(`StatefulShellRoute`)가 다시 세워지며 열려 있던 탭이 초기화된다.
      final String next = await firstRouteAfterSignIn(container);
      if (next != AppRoutes.dashboard) router?.go(next);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      // 트레이너 계정은 토스트 대신 화면 위 안내가 남는다(#3137).
      if (e is TrainerAccountSignInRejected) return;
      // 비밀번호 탓은 서버가 자격 증명을 거절했을 때만 한다(#1940).
      showAppToast(
        context,
        signInFailureText(l, signInFailureOf(e)),
        type: AppToastType.error,
      );
    }
  }

  /// 카카오·구글 로그인(#330).
  ///
  /// 모바일은 SDK 로그인 창을 띄우는 동안 화면을 막는다. 웹 카카오는 팝업을 기다리는
  /// 동안 막지 않는다 — 팝업을 닫아도 앱은 알 수 없어서, 막으면 화면이 멈춘 채로
  /// 남는다. 다시 누르면 새 팝업이 열리고, 동의를 마치면 그때부터 진행 중이 된다.
  Future<void> _social(SocialLoginProvider provider) async {
    if (_loading) return;
    final MemberSocialLogin social = ref.read(memberSocialLoginProvider);
    if (!social.isEnabled(provider)) return;
    if (!social.waitsInPopup(provider)) setState(() => _loading = true);
    final SocialSignInResult result = await social.signIn(
      provider,
      onAuthorized: () {
        if (mounted) setState(() => _loading = true);
      },
    );
    if (!mounted) return;
    await _completeSocial(result);
  }

  /// 웹 구글 버튼이 로그인을 마쳤다. 다른 로그인이 진행 중이면 받지 않는다.
  void _onGoogleWebResult(SocialSignInResult result) {
    if (_loading || !mounted) return;
    unawaited(_completeSocial(result));
  }

  Future<void> _completeSocial(SocialSignInResult result) async {
    final AppLocalizations l = AppLocalizations.of(context);
    final SocialSignInSuccess success;
    switch (result) {
      case SocialSignInSuccess():
        success = result;
      case SocialSignInCancelled():
        // 창을 닫은 것은 실패가 아니다 — 아무 안내 없이 화면에 머문다.
        setState(() => _loading = false);
        return;
      case SocialSignInFailure(:final SocialSignInFailureReason reason):
        setState(() => _loading = false);
        showAppToast(
          context,
          reason == SocialSignInFailureReason.popupBlocked
              ? l.authSocialPopupBlocked
              : l.authSocialSignInFailed,
          type: AppToastType.error,
        );
        return;
    }
    // 이메일 로그인과 같은 이유로 먼저 붙들어 둔다(#1927).
    // 라우터가 없는 자리(위젯 하나만 띄우는 테스트)에서는 옮길 곳도 없다.
    final GoRouter? router = GoRouter.maybeOf(context);
    final ProviderContainer container = ProviderScope.containerOf(
      context,
      listen: false,
    );
    setState(() => _loading = true);
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .socialLogin(
            provider: success.provider.id,
            token: success.token,
            name: success.name,
          );
      final String next = await firstRouteAfterSignIn(container);
      if (next != AppRoutes.dashboard) router?.go(next);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      if (e is TrainerAccountSignInRejected) return;
      // 확인 안 된 이메일이 기존 계정의 이메일과 같다(#1551) — 서버가 따로 계정을
      // 만들지 않았으니, 처음 가입한 방법으로 들어오라고 알린다.
      final bool emailInUse =
          e is DioException &&
          isSocialEmailInUse(e.response?.statusCode, e.response?.data);
      showAppToast(
        context,
        emailInUse ? l.authSocialEmailInUse : l.authSocialSignInFailed,
        type: AppToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final MemberSocialLogin social = ref.watch(memberSocialLoginProvider);
    final AppConfig config = ref.watch(appConfigProvider);
    final Uri? demoSite = demoSiteEntryAddress(config.demoSiteUrl);
    return AppAuthLayout(
      // 브랜드 — On-Care 로고 (테두리 없이 크게)
      logo: Image.asset(
        'assets/images/oncare-logo.png',
        width: _kLogoSize,
        height: _kLogoSize,
        fit: BoxFit.contain,
      ),
      title: 'On - Care',
      subtitle: l.authTagline,
      // 이메일·비밀번호를 한 묶음으로 알려 함께 채우고 저장하게 한다(#2295).
      // 화면을 그냥 떠날 때는 저장하지 않는다 — 기본값(commit)이면 틀린
      // 비밀번호를 남기고 나가도 저장 제안이 뜬다.
      child: config.showsServiceEnded
          ? _ServiceEndedEntry(onEnterDemo: () => _enterDemo(demoSite))
          : AutofillGroup(
              onDisposeAction: AutofillContextAction.cancel,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  // 트레이너 계정으로 로그인하려 했다(#3137). 다음 로그인 시도까지
                  // 남겨, 같은 계정으로 다시 시도하지 않고 트레이너 웹으로 가게 한다.
                  if (ref.watch(trainerAccountNoticeProvider)) ...<Widget>[
                    _TrainerAccountNotice(address: trainerWebAddress()),
                    const SizedBox(height: OnCareSpacing.s16),
                  ],
                  AppTextField(
                    key: const ValueKey<String>('member-login-email'),
                    controller: _email,
                    hint: l.authEmailHint,
                    errorText: _errors.of(_Field.email),
                    prefixIcon: AppIcon.setOf(context).mail,
                    size: AppFieldSize.large,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    // 로그인 아이디가 이메일이다 — 비밀번호 관리자는 username 을 보고
                    // 비밀번호 칸과 짝을 짓는다(#2295).
                    autofillHints: const <String>[
                      AutofillHints.username,
                      AutofillHints.email,
                    ],
                    onChanged: _onEdited,
                  ),
                  const SizedBox(height: OnCareSpacing.s12),
                  AppTextField(
                    key: const ValueKey<String>('member-login-password'),
                    controller: _password,
                    hint: l.authPasswordHint,
                    errorText: _errors.of(_Field.password),
                    prefixIcon: AppIcon.setOf(context).lock,
                    size: AppFieldSize.large,
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    autofillHints: const <String>[AutofillHints.password],
                    onChanged: _onEdited,
                    onSubmitted: (_) => _login(),
                    // 트레이너 웹 로그인과 같은 부품이다(#2226).
                    suffix: AppPasswordToggle(
                      obscure: _obscure,
                      showLabel: l.a11yShowPassword,
                      hideLabel: l.a11yHidePassword,
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  // 이메일·비밀번호를 잊은 회원이 되찾는 입구(#2824). 비밀번호 칸
                  // 바로 아래 오른쪽 — 막혔다는 걸 깨닫는 자리다. 좁은 폭에서는
                  // 줄을 바꾼다.
                  Wrap(
                    alignment: WrapAlignment.end,
                    children: <Widget>[
                      AppButton(
                        key: const ValueKey<String>('member-login-find-email'),
                        label: l.authFindEmail,
                        onPressed: _loading
                            ? null
                            : () => context.push(AppRoutes.findEmail),
                        variant: AppButtonVariant.text,
                        size: OnCareButtonSize.small,
                      ),
                      AppButton(
                        key: const ValueKey<String>(
                          'member-login-forgot-password',
                        ),
                        label: l.authForgotPassword,
                        onPressed: _loading
                            ? null
                            : () => context.push(AppRoutes.passwordReset),
                        variant: AppButtonVariant.text,
                        size: OnCareButtonSize.small,
                      ),
                    ],
                  ),
                  const SizedBox(height: OnCareSpacing.s12),
                  AppButton(
                    key: const ValueKey<String>('member-login-submit'),
                    label: l.authSignInAction,
                    onPressed: _login,
                    loading: _loading,
                    size: OnCareButtonSize.large,
                    fullWidth: true,
                  ),
                  const SizedBox(height: OnCareSpacing.s16),
                  ...<Widget>[
                    AppLabeledDivider(label: l.authSocialDivider),
                    const SizedBox(height: OnCareSpacing.s16),
                    // 전체 폭 버튼이면 로그인 버튼과 무게가 같고 화면이 길어진다 —
                    // 원형 아이콘 버튼으로 가운데에 나란히 둔다(#1783).
                    //
                    // 키가 없는 provider 는 자리를 지킨 채 꺼 두고, 하나도 없으면 아래에
                    // '준비 중' 안내를 단다 — 숨기면 화면 배치가 바뀐다(#2769).
                    //
                    // 웹 구글은 구글이 그리는 같은 크기의 원형 버튼이다(#330).
                    //
                    // 애플은 iOS 에만 같은 크기로 둔다(#3499, App Review Guideline 4.8).
                    AppSocialLoginRow(
                      children: <Widget>[
                        AppSocialLoginButton(
                          key: const ValueKey<String>('member-login-kakao'),
                          provider: AppSocialProvider.kakao,
                          label: l.authKakaoAction,
                          onPressed:
                              _loading ||
                                  !social.isEnabled(SocialLoginProvider.kakao)
                              ? null
                              : () => _social(SocialLoginProvider.kakao),
                        ),
                        social.googleButton(
                          busy: _loading,
                          appButton: AppSocialLoginButton(
                            key: const ValueKey<String>('member-login-google'),
                            provider: AppSocialProvider.google,
                            label: l.authGoogleAction,
                            onPressed:
                                _loading ||
                                    !social.isEnabled(
                                      SocialLoginProvider.google,
                                    )
                                ? null
                                : () => _social(SocialLoginProvider.google),
                          ),
                          disabledAppButton: AppSocialLoginButton(
                            key: const ValueKey<String>('member-login-google'),
                            provider: AppSocialProvider.google,
                            label: l.authGoogleAction,
                            onPressed: null,
                          ),
                        ),
                        if (social.offers(SocialLoginProvider.apple))
                          AppSocialLoginButton(
                            key: const ValueKey<String>('member-login-apple'),
                            provider: AppSocialProvider.apple,
                            label: l.authAppleAction,
                            onPressed:
                                _loading ||
                                    !social.isEnabled(SocialLoginProvider.apple)
                                ? null
                                : () => _social(SocialLoginProvider.apple),
                          ),
                      ],
                    ),
                    if (!social.anyEnabled) ...<Widget>[
                      const SizedBox(height: OnCareSpacing.s8),
                      Text(
                        l.authSocialComingSoon,
                        key: const ValueKey<String>('member-login-social-soon'),
                        textAlign: TextAlign.center,
                        style: context.oncare
                            .text(OnCareTypography.bodySmall)
                            .copyWith(color: OnCareColors.textSecondary),
                      ),
                    ],
                    const SizedBox(height: OnCareSpacing.s12),
                  ],
                  // Wrap 인 이유: Row 로 두면 좁은 폭·큰 글자에서 화면 밖으로 넘친다.
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(
                        l.authNoAccountQuestion,
                        style: context.oncare
                            .text(OnCareTypography.bodySmall)
                            .copyWith(color: OnCareColors.textSecondary),
                      ),
                      AppButton(
                        label: l.authSignUpAction,
                        onPressed: () => context.push(AppRoutes.signUp),
                        variant: AppButtonVariant.text,
                        size: OnCareButtonSize.small,
                      ),
                    ],
                  ),
                  // 로그인 없이 들어가는 경로는 기본으로 감춰 둔다 — 되돌릴
                  // 여지를 남겨야 해서 지우는 대신 플래그로 막았다. (#1526)
                  // 데모 배포는 이 플래그를 켠다(#3423). 로그인이 이 화면의 주 동작이라
                  // 맨 아래 알약 버튼으로 두어 꽉 찬 로그인 버튼과 구별한다(#3432).
                  // 운영 웹 빌드는 데모 사이트 주소를 받아 같은 버튼을 띄운다(#3437).
                  if (config.showDemoEntry || demoSite != null) ...<Widget>[
                    const SizedBox(height: OnCareSpacing.s16),
                    Center(
                      child: AppButton(
                        key: const Key('demoEnterButton'),
                        label: l.authDemoAction,
                        onPressed: _loading ? null : () => _enterDemo(demoSite),
                        variant: AppButtonVariant.brandOutline,
                        pill: true,
                      ),
                    ),
                    // 배포 데모는 두 앱이 각자 브라우저 안의 예시 데이터로 돈다 —
                    // 한쪽에서 남긴 기록이 다른 쪽에 보이지 않는 것을 미리 알린다(#3423).
                    const SizedBox(height: OnCareSpacing.s8),
                    Text(
                      l.authDemoNote,
                      key: const Key('demoEntryNote'),
                      textAlign: TextAlign.center,
                      style: context.oncare
                          .text(OnCareTypography.caption)
                          .copyWith(color: OnCareColors.textTertiary),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

/// 트레이너 계정 안내 — 회원 앱 대신 트레이너 웹을 쓰라고 알린다. (#3137)
///
/// 웹 빌드는 같은 배포의 트레이너 웹을 여는 버튼을 단다. 모바일 앱은 열 주소를
/// 정할 기준이 없어 문구만 보인다.
class _TrainerAccountNotice extends StatelessWidget {
  const _TrainerAccountNotice({required this.address});

  final Uri? address;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Uri? target = address;
    return AppBanner(
      key: const ValueKey<String>('member-login-trainer-account'),
      tone: AppBannerTone.caution,
      title: l.authTrainerAccountTitle,
      message: l.authTrainerAccountMessage,
      actionLabel: target == null ? null : l.authTrainerAccountOpenWeb,
      onAction: target == null
          ? null
          : () => launchUrl(target, webOnlyWindowName: '_self'),
    );
  }
}

/// 서비스 종료 안내 — 로그인·가입 대신 체험판으로 들어가는 길만 남긴다.
///
/// 로그인 화면과 같은 틀·버튼 크기를 써서 로고 아래 자리만 바뀐다.
class _ServiceEndedEntry extends StatelessWidget {
  const _ServiceEndedEntry({required this.onEnterDemo});

  final VoidCallback onEnterDemo;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l.authServiceEndedNotice,
          key: const Key('serviceEndedNotice'),
          textAlign: TextAlign.center,
          style: context.oncare
              .text(OnCareTypography.bodySmall)
              .copyWith(color: OnCareColors.textSecondary),
        ),
        const SizedBox(height: OnCareSpacing.s16),
        AppButton(
          key: const Key('demoEnterButton'),
          label: l.authDemoAction,
          onPressed: onEnterDemo,
          size: OnCareButtonSize.large,
          fullWidth: true,
        ),
      ],
    );
  }
}
