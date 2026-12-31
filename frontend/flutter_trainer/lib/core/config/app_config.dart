import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oncare_social_login/oncare_social_login.dart';

/// Deployment environment. Selected at build time via `--dart-define=ENV`.
enum Environment { dev, staging, prod }

/// 데모 배포(GitHub Pages) 빌드 표시 — `--dart-define=DEMO_BUILD=true` (#3022).
///
/// 컴파일 타임 상수다. [kDemoCodeIncluded] 가 이 값으로 목업 코드의 포함 여부를 정한다.
const bool kDemoBuild = bool.fromEnvironment('DEMO_BUILD');

/// 목업·데모 코드(로컬 API·시드·목업 저장소)가 이 빌드에 들어가는가(#3157).
///
/// 데모 빌드이거나 릴리스가 아닌 빌드(`flutter run`·테스트·프로파일)면 참이다. 운영
/// 릴리스 빌드(`DEMO_BUILD` 없음)에서는 **상수 false** 라 [AppConfig.useMockApi] 가
/// 늘 false 로 접히고, 그 뒤의 목업 분기 전체를 dart2js·AOT 가 트리 셰이킹한다 —
/// 데모 계정·시드 인물·로컬 API 가 운영 배포물에 실리지 않는다. 운영 빌드 산출물에
/// 데모 문자열이 없는지는 `tool/ci/check_prod_web_bundle.py` 가 CI 에서 확인한다.
const bool kDemoCodeIncluded = kDemoBuild || !kReleaseMode;

/// 릴리스 빌드로 내보내면 안 되는 설정 조합 하나(#3022).
///
/// 컴파일 타임 기본값은 로컬 개발용이다(`ENV=dev`·`USE_MOCK_API=true`·예시 주소).
/// 릴리스 빌드 명령에서 define 하나를 빠뜨려도 빌드는 성공하므로, 앱이 기동할 때
/// 스스로 이 목록을 보고 기능 화면에 들어가지 않는다([releaseGuardProblems]).
enum ReleaseProblem {
  /// `ENV` 가 `prod`·`staging` 이 아니다 — API 요청 로그가 켜지고, 오류 보고가
  /// 꺼진다.
  devEnvironment,

  /// 목업(`USE_MOCK_API=true`)인데 데모 빌드 표시(`DEMO_BUILD=true`)가 없다 —
  /// 실서버 대신 기기 안 데모 데이터로 도는 앱이다.
  mockWithoutDemoBuild,

  /// 실서버를 부르는데 API 주소가 예시·로컬 주소다(`example.com` 계열 등).
  placeholderApiUrl,

  /// 실서버를 부르는데 API 주소가 `https://` 가 아니거나 읽을 수 없다.
  insecureApiUrl,

  /// 데모 빌드 표시(`DEMO_BUILD=true`) 없이 로그인 화면의 데모 진입
  /// (`SHOW_DEMO_ENTRY=true`)이 켜졌다 — 실제 사용자가 데모 계정으로 들어가 데모
  /// 데이터를 보게 된다(#3147).
  demoEntryWithoutDemoBuild,
}

/// 실서버 주소로 쓸 수 없는 예약·로컬 호스트(RFC 2606·6761).
bool isPlaceholderHost(String host) {
  final String h = host.toLowerCase();
  const List<String> reservedDomains = <String>[
    'example.com',
    'example.org',
    'example.net',
  ];
  const List<String> reservedTlds = <String>[
    '.example',
    '.test',
    '.invalid',
    '.localhost',
  ];
  return h == 'localhost' ||
      h == '127.0.0.1' ||
      h == '::1' ||
      reservedDomains.any((String d) => h == d || h.endsWith('.$d')) ||
      reservedTlds.any(h.endsWith);
}

/// [apiBaseUrl] 이 실서버 주소로 쓸 수 있는가 — 문제 목록을 돌려준다.
List<ReleaseProblem> apiBaseUrlProblems(String apiBaseUrl) {
  final Uri? uri = Uri.tryParse(apiBaseUrl.trim());
  if (uri == null || uri.host.isEmpty) {
    return const <ReleaseProblem>[ReleaseProblem.insecureApiUrl];
  }
  return <ReleaseProblem>[
    if (uri.scheme != 'https') ReleaseProblem.insecureApiUrl,
    if (isPlaceholderHost(uri.host)) ReleaseProblem.placeholderApiUrl,
  ];
}

/// [apiBaseUrl] 이 이 컴퓨터(루프백)의 백엔드인가 — 데모 Pages 의 `local` 빌드용.
bool isLoopbackApiUrl(String apiBaseUrl) {
  final String host = (Uri.tryParse(apiBaseUrl.trim())?.host ?? '')
      .toLowerCase();
  return host == 'localhost' ||
      host == '127.0.0.1' ||
      host == '::1' ||
      host == '[::1]';
}

/// 기동 시 가드가 볼 문제 목록. 릴리스 모드가 아니면(`flutter run`·테스트) 늘
/// 비어 있다 — 로컬 개발은 기본값 그대로 돈다(#3022).
List<ReleaseProblem> releaseGuardProblems(
  AppConfig config, {
  bool releaseMode = kReleaseMode,
}) => releaseMode ? config.releaseProblems() : const <ReleaseProblem>[];

/// App-wide configuration resolved from `--dart-define`s at build time.
///
/// Mirrors the user app (`frontend/flutter`) so both On-Care apps share
/// the same networking contract. 운영 웹 빌드(`aws-frontend-deploy.yml`)는
/// `USE_MOCK_API=false`·`API_BASE_URL`(저장소 변수)·`ENV=prod` 를 넘겨 실서버를
/// 본다. GitHub Pages 데모 빌드(`deploy.yml`)는 기본으로 `USE_MOCK_API=true` 를
/// 넘겨 브라우저 drift 시드를 읽는다(#2810).
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required bool useMockApi,
    this.showDemoEntry = false,
    this.demoSiteUrl,
    this.demoAutoEnter = false,
    this.serviceEnded = false,
    this.sentryDsn,
    this.demoBuild = false,
    this.socialLogin = const SocialLoginConfig(),
  }) : mockApiRequested = useMockApi;

  final Environment environment;

  /// Base URL of the FastAPI backend, including the `/v1` prefix.
  final String apiBaseUrl;

  /// When true, feature providers resolve to the in-memory / drift mock
  /// repositories instead of the Dio-backed ones. Used for the demo
  /// bypass and while running without a backend.
  ///
  /// [mockApiRequested] 는 빌드 값 그대로이고, 이 값은 [kDemoCodeIncluded] 를 함께
  /// 본다 — 운영 릴리스에서는 늘 false 라 목업 분기가 번들에서 빠진다(#3157).
  bool get useMockApi => kDemoCodeIncluded && mockApiRequested;

  /// 빌드 값(`USE_MOCK_API`) 그대로 — 목업을 요청했는가. 릴리스 가드
  /// ([releaseProblems])는 이 값을 본다. 운영 릴리스에 목업을 잘못 요청한 빌드도
  /// 가드가 알아채야 해서다.
  final bool mockApiRequested;

  /// 로그인 화면에 로그인 없이 들어가는 `트레이너 체험하기` 진입을 노출할지. (#1526)
  ///
  /// 기본은 꺼짐 — 로그인 없이 콘솔로 들어가는 경로를 화면에서 내렸다. 진입
  /// 코드와 문구는 그대로 살려 두고 노출만 막는다. 주석 처리 대신 플래그인
  /// 이유: 죽은 코드는 주변이 바뀌면 그대로 되살아나지 않지만, 플래그는 경로가
  /// 살아 있어 테스트가 계속 지켜 준다. 사용자 앱과 같은 이름·같은 기본값이다.
  ///
  /// 다시 열 때: `--dart-define=SHOW_DEMO_ENTRY=true`
  final bool showDemoEntry;

  /// 로그인 화면 `체험하기` 가 옮겨 갈 둘러보기 데모 주소(#3437) —
  /// `--dart-define=DEMO_SITE_URL=https://…/trainer/`.
  ///
  /// 운영 웹 빌드(`aws-frontend-deploy.yml`)만 넘긴다. 운영 서버는 데모 폴백이
  /// 꺼져 있어 앱 안 데모([showDemoEntry])로는 화면이 비므로, 체험하기를 누르면
  /// 같은 탭에서 이 주소(GitHub Pages 데모의 트레이너 웹)로 간다. 값이 있으면
  /// [showDemoEntry] 가 꺼져 있어도 버튼이 뜬다. 비우면 지금처럼 [showDemoEntry]
  /// 만 본다. `https://` 가 아닌 값은 버리고 버튼도 띄우지 않는다
  /// (`demoSiteEntryAddress`). 회원 앱과 같은 이름이다.
  final String? demoSiteUrl;

  /// 기동하면 로그인 화면 없이 곧장 데모로 들어가 달라는 빌드 값(#3437) —
  /// `--dart-define=DEMO_AUTO_ENTER=true`. 데모 Pages 의 목업 빌드(`deploy.yml`)만
  /// 넘긴다. 실제로 쓰이는지는 [autoEntersDemo] 가 정한다. 회원 앱과 같은 이름이다.
  final bool demoAutoEnter;

  /// 곧장 데모로 들어가는가 — 데모 빌드 표시([demoBuild])가 있는 목업 빌드에서
  /// [demoAutoEnter] 를 받았을 때만 참이다. 데모 Pages 의 실서버(`real`·`local`)
  /// 빌드나 운영 빌드에서는 값이 섞여 와도 거짓이다.
  bool get autoEntersDemo => demoAutoEnter && demoBuild && useMockApi;

  /// 서비스 종료 표시 — `--dart-define=SERVICE_ENDED=true`. 데모 Pages 의 목업
  /// 빌드(`deploy.yml`)만 넘긴다. 실제로 쓰이는지는 [showsServiceEnded] 가 정한다.
  final bool serviceEnded;

  /// 로그인 화면이 입력 칸 대신 종료 안내와 `체험하기` 만 보이는가. 서버로
  /// 로그인하는 빌드에서는 값이 섞여 와도 거짓이다.
  bool get showsServiceEnded => serviceEnded && demoBuild && useMockApi;

  /// 에러 추적(Sentry) 수신 주소. 비어 있으면 보내지 않는다 (#2839).
  ///
  /// 배포 빌드가 `--dart-define=SENTRY_DSN=...` 으로 넣는다. 데모(목업)·개발
  /// 환경에서는 값이 있어도 보내지 않는다 — `shouldReportErrors` 참고.
  final String? sentryDsn;

  bool get isProd => environment == Environment.prod;

  bool get isDev => environment == Environment.dev;

  /// 데모 배포(GitHub Pages) 빌드 표시 — `--dart-define=DEMO_BUILD=true` (#3022).
  ///
  /// 릴리스 빌드에서 목업을 허용하는 유일한 근거다. 데모 배포 워크플로(`deploy.yml`)만
  /// 넘기고, 운영 웹 빌드는 넘기지 않는다. 회원 앱과 같은 이름·같은 기본값이다.
  final bool demoBuild;

  /// 카카오·구글 로그인 키(`KAKAO_LOGIN_REST_API_KEY`·`GOOGLE_WEB_CLIENT_ID`, #330).
  /// 모두 공개 식별자다. 키가 없는 provider 는 로그인 화면에서 꺼진다.
  final SocialLoginConfig socialLogin;

  /// 소셜 로그인을 목업 저장소로 보내는가 — 고정 데모 토큰을 쓴다(데모·개발).
  /// 실서버 빌드는 [socialLogin] 의 키로 provider 로그인을 연다(#330).
  bool get usesMockSocialLogin => useMockApi;

  /// 실 네트워크로 나가는 요청이 있는가.
  bool get usesNetwork => !useMockApi;

  /// 이 설정을 릴리스로 내보내면 생기는 문제들. 비어 있으면 내보내도 된다(#3022).
  ///
  /// 순수 함수다 — 빌드 모드는 보지 않는다. 기동 가드는 [releaseGuardProblems] 로
  /// 릴리스 모드일 때만 이 목록을 쓴다. 판정 기준은 회원 앱과 같다.
  ///
  /// * 데모 빌드(`DEMO_BUILD=true` + 목업)는 `ENV=dev` 여도 된다.
  /// * 주소는 실서버 모드일 때만 본다. 목업 빌드는 주소를 넘기지 않는다.
  /// * 데모 진입(`SHOW_DEMO_ENTRY`)은 데모 빌드에서만 된다(#3147).
  List<ReleaseProblem> releaseProblems() {
    final bool demoMock = mockApiRequested && demoBuild;
    // 데모 Pages 를 내 컴퓨터 백엔드(localhost)에 붙인 빌드 — 배포 웹에서 회원·트레이너
    // 연동을 로컬 서버로만 확인할 때 쓴다. 데모 빌드에서만 허용한다.
    final bool demoLocal =
        demoBuild && !mockApiRequested && isLoopbackApiUrl(apiBaseUrl);
    return <ReleaseProblem>[
      if (isDev && !demoMock && !demoLocal) ReleaseProblem.devEnvironment,
      if (mockApiRequested && !demoBuild) ReleaseProblem.mockWithoutDemoBuild,
      if (showDemoEntry && !demoBuild) ReleaseProblem.demoEntryWithoutDemoBuild,
      if (usesNetwork && !demoLocal) ...apiBaseUrlProblems(apiBaseUrl),
    ];
  }

  factory AppConfig.fromEnvironment() {
    const envStr = String.fromEnvironment('ENV', defaultValue: 'dev');
    final env = switch (envStr) {
      'prod' => Environment.prod,
      'staging' => Environment.staging,
      _ => Environment.dev,
    };
    const apiBaseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://dev.api.oncare.example.com/v1',
    );
    // Default to mock so `flutter run`/tests work with no backend; the
    // real web build opts in with USE_MOCK_API=false.
    const useMockApi = bool.fromEnvironment('USE_MOCK_API', defaultValue: true);
    const showDemoEntry = bool.fromEnvironment('SHOW_DEMO_ENTRY');
    // 운영 웹 빌드만 넘긴다(#3437). 예: --dart-define=DEMO_SITE_URL=https://…/trainer/
    const demoSiteUrl = String.fromEnvironment('DEMO_SITE_URL');
    // 데모 Pages 목업 빌드만 넘긴다(#3437). 기동하면 곧장 데모로 들어간다.
    const demoAutoEnter = bool.fromEnvironment('DEMO_AUTO_ENTER');
    // 데모 Pages 목업 빌드만 넘긴다. 로그인 화면이 종료 안내로 바뀐다.
    const serviceEnded = bool.fromEnvironment('SERVICE_ENDED');
    const sentryDsn = String.fromEnvironment('SENTRY_DSN');
    // 데모 Pages 빌드만 넘긴다(#3022). 릴리스 가드가 목업을 허용하는 근거다.
    const demoBuild = kDemoBuild;
    return AppConfig(
      environment: env,
      apiBaseUrl: apiBaseUrl,
      useMockApi: useMockApi,
      // 기본값과 같은 값이어도 그대로 흘려보낸다 — SHOW_DEMO_ENTRY 를 주면
      // 여기서 값이 갈린다.
      // ignore: avoid_redundant_argument_values
      showDemoEntry: showDemoEntry,
      demoSiteUrl: demoSiteUrl.trim().isEmpty ? null : demoSiteUrl.trim(),
      // ignore: avoid_redundant_argument_values
      demoAutoEnter: demoAutoEnter,
      // ignore: avoid_redundant_argument_values
      serviceEnded: serviceEnded,
      sentryDsn: sentryDsn.isEmpty ? null : sentryDsn,
      // ignore: avoid_redundant_argument_values
      demoBuild: demoBuild,
      socialLogin: SocialLoginConfig.fromEnvironment(),
    );
  }
}

/// Overridden in [ProviderScope] at startup (see `bootstrap()`), resolved
/// from [AppConfig.fromEnvironment]. Reading it before the override throws.
final appConfigProvider = Provider<AppConfig>((ref) {
  throw UnimplementedError(
    'appConfigProvider must be overridden in bootstrap() before use.',
  );
}, name: 'appConfig');
