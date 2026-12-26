import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oncare_social_login/oncare_social_login.dart';

import 'package:oncare_trainer/app/router/routes.dart';
import 'package:oncare_trainer/core/config/app_config.dart';
import 'package:oncare_trainer/features/auth/domain/repositories/trainer_auth_repository.dart';
import 'package:oncare_trainer/features/auth/presentation/auth_input_error_text.dart';
import 'package:oncare_trainer/features/auth/presentation/controllers/session_controller.dart';
import 'package:oncare_trainer/features/auth/presentation/demo_site_entry.dart';
import 'package:oncare_trainer/features/auth/presentation/trainer_social_login.dart';
import 'package:oncare_trainer/gen/l10n/app_localizations.dart';
import 'package:oncare_ui/oncare_ui.dart';

/// 로그인 화면에서 형식을 검사하는 칸.
enum _Field { email, password }

/// Trainer login screen — email/password login. Layout follows the shared
/// [AppAuthLayout]. Wired to [SessionController].
///
/// 로그인 없이 들어가는 `체험하기` 진입은 [AppConfig.showDemoEntry] 로 감춰
/// 두었다(#1526). `--dart-define=SHOW_DEMO_ENTRY=true` 로 빌드하면 화면 맨 아래에
/// 뜬다 — 데모 배포가 그렇게 빌드한다(#3423, #3432). 운영 웹 빌드는 대신
/// `DEMO_SITE_URL` 을 받아 같은 버튼이 둘러보기 데모 사이트로 옮긴다(#3437).
class TrainerSignInPage extends ConsumerStatefulWidget {
  /// Creates the trainer login screen.
  const TrainerSignInPage({super.key});

  @override
  ConsumerState<TrainerSignInPage> createState() => _TrainerSignInPageState();
}

class _TrainerSignInPageState extends ConsumerState<TrainerSignInPage> {
  /// On-Care 로고 한 변. 부품 치수라 토큰 목록에 없다.
  static const double _logoSize = 128;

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
        .read(trainerSocialLoginProvider)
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

  /// 로그인 뒤에 갈 자리. 딥링크로 들어와 로그인 화면을 거친 경우 인증 게이트가
  /// 목적지를 `?from=` 에 실어 두었으므로, 대시보드가 아니라 그 자리로 잇는다.
  /// 그냥 로그인하러 온 경우에는 없으니 대시보드다. (#701)
  String get _destination =>
      AppRoutes.resumeTarget(GoRouterState.of(context).uri.toString()) ??
      AppRoutes.dashboard;

  /// 데모는 늘 대시보드에서 시작한다(#2765). 이어 갈 자리(`?from=`)는 실서버
  /// 계정의 주소라(회원 id 포함) 데모 데이터에는 없다 — 이어 가면 '찾을 수 없음'
  /// 이 뜨고, 이전 사용자의 위치를 다음 사람에게 보여 주는 셈이 된다.
  ///
  /// 데모 사이트 주소([demoSite])가 있으면(운영 웹 빌드) 같은 탭에서 그리로
  /// 옮긴다 — 운영 서버에는 데모 폴백이 없어 앱 안 데모가 비기 때문이다(#3437).
  void _enterDemo(Uri? demoSite) {
    if (demoSite != null) {
      unawaited(ref.read(demoSiteLauncherProvider)(demoSite));
      return;
    }
    ref.read(sessionControllerProvider.notifier).enterDemo();
    context.go(AppRoutes.dashboard);
  }

  void _onSignUp() => context.push(AppRoutes.signUp);

  /// 카카오·구글 로그인(#330).
  ///
  /// 웹 카카오는 팝업을 기다리는 동안 화면을 막지 않는다 — 팝업을 닫아도 앱은 알 수
  /// 없어서, 막으면 화면이 멈춘 채로 남는다. 다시 누르면 새 팝업이 열리고, 동의를
  /// 마치면 그때부터 진행 중이 된다. 목업(데모) 빌드는 고정 토큰으로 바로 이어진다.
  Future<void> _social(SocialLoginProvider provider) async {
    if (_loading) return;
    final TrainerSocialLogin social = ref.read(trainerSocialLoginProvider);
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
    final SocialSignInSuccess success;
    switch (result) {
      case SocialSignInSuccess():
        success = result;
      case SocialSignInCancelled():
        // 창을 닫은 것은 실패가 아니다 — 아무 안내 없이 화면에 머문다.
        setState(() => _loading = false);
        return;
      case SocialSignInFailure(:final SocialSignInFailureReason reason):
        final AppLocalizations l = AppLocalizations.of(context);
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
    final destination = _destination;
    setState(() => _loading = true);
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .socialLogin(provider: success.provider.id, token: success.token);
      if (!mounted) return;
      context.go(destination);
    } catch (e) {
      // 요청 중 화면을 떠났으면 여기서 끝낸다 — 아래 `AppLocalizations.of` 가
      // 이미 해제된 context 를 조회하게 된다.
      if (!mounted) return;
      setState(() => _loading = false);
      final AppLocalizations l = AppLocalizations.of(context);
      // 확인 안 된 이메일이 기존 계정의 이메일과 같다(#1551) — 서버가 따로 계정을
      // 만들지 않았으니, 처음 가입한 방법으로 들어오라고 알린다.
      showAppToast(
        context,
        e is AuthException && e.failure == AuthFailure.socialEmailInUse
            ? authFailureText(l, e)
            : l.authSocialSignInFailed,
        type: AppToastType.error,
      );
    }
  }

  Future<void> _login() async {
    if (_loading) return;
    // 틀린 칸이 하나라도 있으면 요청을 보내지 않고 칸 아래에 알린다. 서버가
    // 돌려준 실패(인증 실패·네트워크)만 아래에서 토스트로 알린다.
    if (!_errors.validate(_Field.values)) {
      setState(() {});
      return;
    }
    final destination = _destination;
    final email = _email.text.trim();
    final password = _password.text;
    setState(() => _loading = true);
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .login(email: email, password: password);
      // 서버가 받아 준 자격 증명만 브라우저 비밀번호 저장으로 넘긴다(#2295).
      // 성공하면 라우터 가드가 곧 이 화면을 걷어 내므로 `mounted` 를 보기
      // 전에 알린다 — 실패한 경로는 여기를 지나지 않는다.
      TextInput.finishAutofillContext();
      if (!mounted) return;
      context.go(destination);
    } on AuthException catch (e) {
      if (!mounted) return;
      final AppLocalizations l = AppLocalizations.of(context);
      setState(() => _loading = false);
      showAppToast(context, authFailureText(l, e), type: AppToastType.error);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      showAppToast(
        context,
        AppLocalizations.of(context).authErrSignInFailed,
        type: AppToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final OnCareTokens tokens = context.oncare;
    final AppConfig config = ref.watch(appConfigProvider);
    final Uri? demoSite = demoSiteEntryAddress(config.demoSiteUrl);
    // 가입 경로는 이제 실 API 모드에서도 열린다 — `/auth/trainer/register` 가
    // 트레이너 계정을 만든다(#475). 전에는 회원용
    // `/auth/register` 로 나가 role='member' 계정이 생겼고, 그 계정은
    // `/trainer/me` 에서 403 이라 가입해도 아무것도 할 수 없었다.
    const signUpEnabled = true;
    final TrainerSocialLogin social = ref.watch(trainerSocialLoginProvider);
    return AppAuthLayout(
      // 브랜드 — On-Care 로고(테두리 없이 크게).
      logo: Image.asset(
        'assets/images/oncare-logo.png',
        width: _logoSize,
        height: _logoSize,
        fit: BoxFit.contain,
      ),
      title: l.appTitleSpaced,
      subtitle: l.authTagline,
      // 이메일·비밀번호를 한 묶음으로 알려 브라우저가 함께 채우고 저장하게 한다
      // (#2295). 화면을 그냥 떠날 때는 저장하지 않는다 — 기본값(commit)이면
      // 틀린 비밀번호를 남기고 뒤로 가도 저장 제안이 뜬다.
      child: config.showsServiceEnded
          ? _ServiceEndedEntry(onEnterDemo: () => _enterDemo(demoSite))
          : AutofillGroup(
              onDisposeAction: AutofillContextAction.cancel,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  AppTextField(
                    key: const ValueKey<String>('trainer-login-email'),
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
                    key: const ValueKey<String>('trainer-login-password'),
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
                    // 회원 앱 로그인과 같은 부품이다(#2226).
                    suffix: AppPasswordToggle(
                      obscure: _obscure,
                      showLabel: l.a11yShowPassword,
                      hideLabel: l.a11yHidePassword,
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  // 이메일·비밀번호를 잊은 트레이너가 되찾는 입구(#2824). 회원 앱
                  // 로그인과 같은 자리 — 비밀번호 칸 바로 아래 오른쪽이다. 영어 문구가
                  // 길어 좁은 폭에서는 줄을 바꾼다.
                  Wrap(
                    alignment: WrapAlignment.end,
                    children: <Widget>[
                      AppButton(
                        key: const ValueKey<String>('trainer-login-find-email'),
                        label: l.authFindEmail,
                        onPressed: _loading
                            ? null
                            : () => context.push(AppRoutes.findEmail),
                        variant: AppButtonVariant.text,
                        size: OnCareButtonSize.small,
                      ),
                      AppButton(
                        key: const ValueKey<String>(
                          'trainer-login-forgot-password',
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
                    key: const ValueKey<String>('trainer-login-submit'),
                    label: l.authSignInAction,
                    onPressed: _login,
                    size: OnCareButtonSize.large,
                    loading: _loading,
                    fullWidth: true,
                  ),
                  const SizedBox(height: OnCareSpacing.s16),
                  AppLabeledDivider(label: l.authSocialDivider),
                  const SizedBox(height: OnCareSpacing.s16),
                  // 회원앱 로그인과 같은 모양 — 가운데에 나란히 놓인 원형 아이콘
                  // 버튼이다(#1783).
                  //
                  // 키가 없는 provider 는 자리를 지킨 채 꺼 두고, 하나도 없으면 아래에
                  // '준비 중' 안내를 단다 — 숨기면 화면 배치가 바뀐다(#2769).
                  //
                  // 웹 구글은 구글이 그리는 같은 크기의 원형 버튼이다(#330).
                  AppSocialLoginRow(
                    children: <Widget>[
                      AppSocialLoginButton(
                        key: const ValueKey<String>('trainer-login-kakao'),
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
                          key: const ValueKey<String>('trainer-login-google'),
                          provider: AppSocialProvider.google,
                          label: l.authGoogleAction,
                          onPressed:
                              _loading ||
                                  !social.isEnabled(SocialLoginProvider.google)
                              ? null
                              : () => _social(SocialLoginProvider.google),
                        ),
                        disabledAppButton: AppSocialLoginButton(
                          key: const ValueKey<String>('trainer-login-google'),
                          provider: AppSocialProvider.google,
                          label: l.authGoogleAction,
                          onPressed: null,
                        ),
                      ),
                    ],
                  ),
                  if (!social.anyEnabled) ...<Widget>[
                    const SizedBox(height: OnCareSpacing.s8),
                    Text(
                      l.authSocialComingSoon,
                      key: const ValueKey<String>('trainer-login-social-soon'),
                      textAlign: TextAlign.center,
                      style: tokens
                          .text(OnCareTypography.bodySmall)
                          .copyWith(color: OnCareColors.textSecondary),
                    ),
                  ],
                  const SizedBox(height: OnCareSpacing.s12),
                  if (signUpEnabled)
                    // Wrap, not Row: 영어 문구("Don't have an account?" +
                    // "Sign up")는 한국어보다 길어 좁은 폭에서 Row 가 넘쳤다.
                    // 줄바꿈으로 흘려보내면 어느 언어에서도 잘리지 않는다. (#501)
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          l.authNoAccountQuestion,
                          style: tokens
                              .text(OnCareTypography.bodySmall)
                              .copyWith(color: OnCareColors.textSecondary),
                        ),
                        AppButton(
                          label: l.authSignUpAction,
                          onPressed: _loading ? null : _onSignUp,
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
                      style: tokens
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
