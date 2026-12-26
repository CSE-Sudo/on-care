// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'On-Care 트레이너';

  @override
  String get scheduleStatusUpcoming => '예정';

  @override
  String get scheduleStatusDone => '완료';

  @override
  String get scheduleStatusCancelled => '취소';

  @override
  String get scheduleStatusNoShow => '노쇼';

  @override
  String get schedCancel => '취소';

  @override
  String get schedNoShow => '노쇼 처리';

  @override
  String get schedCancelTitle => '이 PT를 취소할까요?';

  @override
  String schedCancelConfirm(String time, String name) {
    return '$time $name님 PT가 취소로 기록돼요. 일정은 지워지지 않아요.';
  }

  @override
  String get schedCancelSource => '처리 구분';

  @override
  String get schedCancelByMember => '회원 취소';

  @override
  String get schedCancelByTrainer => '트레이너 취소';

  @override
  String get schedCancelByOther => '기타';

  @override
  String get schedCancelReasonHint => '사유 (선택, 트레이너만 봐요)';

  @override
  String get schedCancelFailed => '취소 처리하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get schedNoShowTitle => '노쇼로 기록할까요?';

  @override
  String schedNoShowConfirm(String time, String name) {
    return '$time $name님이 오지 않은 것으로 기록돼요.';
  }

  @override
  String get schedNoShowFailed => '노쇼 처리하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String schedCancelledBy(String source, String date) {
    return '$source · $date';
  }

  @override
  String get schedDeleteMeansRemove => '기록이 지워져요. 진행되지 않은 PT는 취소·노쇼로 남기세요.';

  @override
  String get schedDeleteMeansRemoveFinished =>
      '기록이 지워져요. 이미 완료한 일정이라 되돌릴 수 없어요.';

  @override
  String get schedDeleteDoneRemovesMemberRecord =>
      '회원 앱의 PT 기록과 운동 기록에서도 함께 사라져요. 이미 보낸 개인운동은 그대로 남아요.';

  @override
  String get scheduleStatusGap => '공백';

  @override
  String get sessionTypePersonalTraining => '1:1 PT';

  @override
  String get sessionTypeConsultation => '상담';

  @override
  String get navDashboard => '대시보드';

  @override
  String get navClients => '회원';

  @override
  String get navSchedule => '스케줄';

  @override
  String get navCoaching => '프로그램';

  @override
  String get navReports => '리포트';

  @override
  String get navConsultations => '상담 요청';

  @override
  String get actionSave => '저장';

  @override
  String get actionSaved => '저장됨';

  @override
  String get actionCancel => '취소';

  @override
  String get actionEdit => '수정';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionClose => '닫기';

  @override
  String get actionDone => '완료';

  @override
  String get actionMore => '더보기';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionChange => '변경';

  @override
  String get actionAdd => '추가';

  @override
  String get actionSend => '보내기';

  @override
  String get actionReset => '초기화';

  @override
  String get notFoundTitle => '페이지를 찾을 수 없어요';

  @override
  String get notFoundMessage => '주소가 잘못됐거나 더 이상 없는 페이지예요. 주소를 다시 확인해 주세요.';

  @override
  String get notFoundGoDashboard => '대시보드로 가기';

  @override
  String get notFoundGoSignIn => '로그인하러 가기';

  @override
  String get misconfiguredBuildTitle => '이 빌드는 잘못 구성됐어요';

  @override
  String get misconfiguredBuildMessage =>
      '실제 사용자에게 쓸 수 없는 설정으로 빌드되어 앱을 열지 않았어요. 배포 담당자에게 아래 내용을 알려 주세요.';

  @override
  String get misconfiguredBuildDetailsTitle => '고쳐야 할 빌드 설정';

  @override
  String get misconfiguredBuildDevEnvironment => 'ENV 가 prod 또는 staging 이 아니에요';

  @override
  String get misconfiguredBuildMockWithoutDemo =>
      '데모 빌드 표시 없이 데모 데이터를 쓰고 있어요 (USE_MOCK_API, DEMO_BUILD)';

  @override
  String get misconfiguredBuildPlaceholderApiUrl =>
      'API 주소가 예시·로컬 주소예요 (API_BASE_URL)';

  @override
  String get misconfiguredBuildInsecureApiUrl =>
      'API 주소가 https:// 로 시작하지 않아요 (API_BASE_URL)';

  @override
  String get misconfiguredBuildDemoEntry =>
      '데모 빌드 표시 없이 로그인 화면에 데모 진입이 켜져 있어요 (SHOW_DEMO_ENTRY, DEMO_BUILD)';

  @override
  String get appWordmarkTrainer => '트레이너';

  @override
  String get appAvatarFallback => '트';

  @override
  String sidebarMyTooltip(String name) {
    return '$name · 내 정보';
  }

  @override
  String get authTagline => '회원의 식단·운동 기록을 한눈에 보고 코칭하는 트레이너 전용 공간';

  @override
  String get authEmailHint => '이메일';

  @override
  String get authPasswordHint => '비밀번호';

  @override
  String get authSignInAction => '로그인';

  @override
  String get authNoAccountQuestion => '계정이 없으신가요?';

  @override
  String get authSignUpAction => '회원가입';

  @override
  String get authDemoAction => '체험하기';

  @override
  String get authServiceEndedTitle => '서비스가 종료되었어요';

  @override
  String get authServiceEndedMessage =>
      '지금은 로그인 없이 예시 데이터로 둘러보는 체험판만 이용할 수 있어요.';

  @override
  String get authDemoNote => '예시 데이터 사용 · 회원 연동은 로그인 후';

  @override
  String get authSocialDivider => 'SNS 계정으로 로그인';

  @override
  String get authKakaoAction => '카카오로 시작하기';

  @override
  String get authGoogleAction => '구글로 시작하기';

  @override
  String get authSignUpSubtitle => 'On-Care 계정을 만들어 회원 관리를 시작하세요';

  @override
  String get authName => '이름';

  @override
  String get signUpPasswordHint => '비밀번호 (영문·숫자 포함 8자 이상)';

  @override
  String get authPasswordConfirm => '비밀번호 확인';

  @override
  String get authSignUpAndStart => '가입하고 시작하기';

  @override
  String get consentAll => '전체 동의';

  @override
  String get consentRequiredTag => '[필수]';

  @override
  String get consentOptionalTag => '[선택]';

  @override
  String get consentView => '보기';

  @override
  String get consentTerms => '이용약관 동의';

  @override
  String get consentPrivacy => '개인정보 수집·이용 동의';

  @override
  String get consentAge14 => '만 14세 이상이에요';

  @override
  String get consentAge14Detail => '만 14세 미만은 가입할 수 없어요.';

  @override
  String get consentRequiredHint => '필수 항목에 모두 동의해야 다음으로 넘어갈 수 있어요.';

  @override
  String get consentPageTitle => '서비스 이용 동의';

  @override
  String get consentPageSubtitle => '계속 이용하려면 아래 항목을 확인하고 동의해 주세요.';

  @override
  String get consentPageAction => '동의하고 계속하기';

  @override
  String get consentPageFailed => '동의를 저장하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get authHasAccount => '이미 계정이 있으신가요?';

  @override
  String get authErrEmptyCredentials => '이메일과 비밀번호를 입력해 주세요';

  @override
  String get authSocialSignInFailed => '소셜 로그인을 하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get authSocialComingSoon => '소셜 로그인은 준비 중이에요. 이메일로 로그인해 주세요.';

  @override
  String get authSocialPopupBlocked =>
      '로그인 창이 차단됐어요. 이 사이트의 팝업을 허용한 뒤 다시 시도해 주세요.';

  @override
  String get authErrSignInFailed => '로그인하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get authSessionExpired => '로그인이 만료됐어요. 다시 로그인해 주세요.';

  @override
  String get authErrNameEmpty => '이름을 입력해 주세요';

  @override
  String get authErrNameTooLong => '이름은 100자까지 입력할 수 있어요';

  @override
  String get authErrEmailEmpty => '이메일을 입력해 주세요';

  @override
  String get authErrEmailInvalid => '이메일 형식이 올바르지 않아요';

  @override
  String get authErrEmailTooLong => '이메일은 255자까지 입력할 수 있어요';

  @override
  String get authErrPasswordEmpty => '비밀번호를 입력해 주세요';

  @override
  String get authErrPasswordWeak => '영문과 숫자를 포함해 8자 이상 입력해 주세요';

  @override
  String get authErrPasswordTooLong => '비밀번호는 64자까지 입력할 수 있어요 (한글·이모지는 더 짧게)';

  @override
  String get authErrPhoneInvalid => '전화번호를 010-0000-0000 형식으로 입력해 주세요';

  @override
  String get authErrBirthDateInvalid => '생년월일을 1996-03-21 형식으로 입력해 주세요';

  @override
  String get authErrPasswordMismatch => '비밀번호가 일치하지 않아요';

  @override
  String get authErrSignUpFailed => '가입하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get dashTitle => '대시보드';

  @override
  String get dashActivityRecommendRoutine => '프로그램 구성을 조정해 보세요.';

  @override
  String get dashActivityRecommendChat => '메시지에서 안부를 물어보세요.';

  @override
  String get dashActivityRecommendDiet => '식단에서 피드백을 남겨 보세요.';

  @override
  String get dashActivityTabProgram => '프로그램';

  @override
  String get dashActivityTabChat => '메시지';

  @override
  String get dashActivityTabClient => '회원';

  @override
  String get dashLoadFailed => '대시보드를 불러오지 못했어요';

  @override
  String get dashUnitCount => '건';

  @override
  String get dashUnitPeople => '명';

  @override
  String get dashMyClients => '담당 회원';

  @override
  String dashDormantClients(int count) {
    return '휴면 $count명';
  }

  @override
  String get dashAllActive => '전원 활성';

  @override
  String get dashNeedsReply => '답장 필요';

  @override
  String dashWaitingClients(int count) {
    return '회원 $count명 대기 중';
  }

  @override
  String get dashAllReplied => '모두 답장했어요';

  @override
  String get dashAttentionClients => '관리 필요';

  @override
  String get dashNoIssues => '이상 없음';

  @override
  String get dashCheckPtSignals => '관리 신호 확인';

  @override
  String get dashMessages => '메시지';

  @override
  String get dashChurnRisk => '이탈 위험';

  @override
  String get dashChurnRiskNone => '이탈 위험 없음';

  @override
  String get dashChurnRiskCheck => '이탈 신호 확인';

  @override
  String get dashChurnRiskTitle => '이탈 위험 회원';

  @override
  String get dashChurnRiskEmpty => '지금은 이탈 위험 신호가 없어요.';

  @override
  String get dashChurnRiskLoading => '최근 운동 기록 확인 중';

  @override
  String get dashChurnRiskUnavailable => '확인할 수 없음 · 눌러서 다시 시도';

  @override
  String get dashActivityFeedbackLoading => '최근 운동 기록을 확인하고 있어요.';

  @override
  String get dashActivityFeedbackUnavailable =>
      '최근 운동 기록을 불러오지 못해 활동 피드백을 확인할 수 없어요. 이탈 위험 카드를 눌러 다시 시도해 주세요.';

  @override
  String get dashActivityDifficultyTitle => '운동 목표 미달·개인운동 미수행';

  @override
  String dashActivityDifficultyDesc(String names) {
    return '$names 회원이 이번 주 운동 목표에 못 미치거나 개인운동을 하지 않았어요. 다음 PT 전에 난이도를 낮추고 최근 피드백을 확인해 주세요.';
  }

  @override
  String get dashActivityInactiveTitle => '기록 끊김';

  @override
  String dashActivityInactiveDesc(String names) {
    return '$names 회원이 며칠째 식단·운동 기록이 없어요. 이탈로 이어지기 전에 먼저 연락해서 재참여를 유도해 보세요.';
  }

  @override
  String get dashActivityDietFeedbackTitle => '식단 피드백 미완료';

  @override
  String dashActivityDietFeedbackDesc(String names) {
    return '$names 회원이 칼로리 목표를 벗어났거나 단백질이 부족한데 최근 7일간 피드백을 받지 못했어요. 식단 피드백을 남겨 확인했다는 걸 알려 주세요.';
  }

  @override
  String dashActivityMoreClients(String shown, int count) {
    return '$shown 외 $count명';
  }

  @override
  String get dashAiSummaryTitle => '활동 피드백';

  @override
  String get dashAiNoClients =>
      '아직 담당 회원이 없어요. 회원을 등록하면 식단·운동 데이터를 모아 코칭 포인트를 짚어 드릴게요.';

  @override
  String get dashAiAllClear =>
      '모든 회원이 순조롭게 진행 중이에요. 이행률이 떨어지거나 식단 피드백이 밀리면 여기에서 먼저 알려 드릴게요.';

  @override
  String get dashTodaySchedule => '오늘의 일정';

  @override
  String get dashSeeAll => '전체 보기';

  @override
  String get dashScheduleLoadFailed => '일정을 불러오지 못했어요';

  @override
  String get dashNoScheduleToday => '오늘 등록된 일정이 없어요';

  @override
  String dashScheduleNowLabel(String time) {
    return '지금 $time';
  }

  @override
  String dashScheduleNextSession(String time, String name) {
    return '다음 일정 $time · $name';
  }

  @override
  String dashScheduleMinutesLeft(int minutes) {
    return '$minutes분 뒤';
  }

  @override
  String dashScheduleInProgress(String time, String name) {
    return '진행 중 $time · $name';
  }

  @override
  String dashScheduleMinutesToEnd(int minutes) {
    return '$minutes분 남음';
  }

  @override
  String get dashPreparePt => 'PT 준비하기';

  @override
  String get dashLeaveMemo => '메모 남기기';

  @override
  String get dashLeaveFeedback => '피드백 남기기';

  @override
  String get dashSessionSent => '보냄';

  @override
  String get dashSessionPrepared => '준비됨';

  @override
  String get dashSessionNoteWritten => '작성 완료';

  @override
  String get dashSessionSentNo => '안 보냄';

  @override
  String get dashSessionPreparedNo => '준비 안됨';

  @override
  String get dashSessionNoteNotWritten => '메모 없음';

  @override
  String get weekdayMon => '월';

  @override
  String get weekdayTue => '화';

  @override
  String get weekdayWed => '수';

  @override
  String get weekdayThu => '목';

  @override
  String get weekdayFri => '금';

  @override
  String get weekdaySat => '토';

  @override
  String get weekdaySun => '일';

  @override
  String get clientsLoadFailed => '회원 정보를 불러오지 못했어요';

  @override
  String get clientsNew => '회원 연결';

  @override
  String get clientsTitle => '회원 관리';

  @override
  String get clientsManagementAttention => '관리 필요';

  @override
  String get clientsFiltersClearAll => '전체 초기화';

  @override
  String get clientsSortLabel => '정렬';

  @override
  String get clientsSortPriority => '관리 필요 우선';

  @override
  String get clientsSortName => '이름 오름차순';

  @override
  String get clientsSortNameDescending => '이름 내림차순';

  @override
  String get clientsSortRecentMessage => '최근 메시지순';

  @override
  String get clientsFilterLabel => '필터';

  @override
  String get clientsPickHint => '왼쪽에서 회원을 선택하면\n대화·식단·운동 기록이 여기에 열려요';

  @override
  String get clientsEmpty => '아직 담당 회원이 없어요';

  @override
  String get clientsEmptyConnectHint =>
      '연결 코드를 받거나 담당 요청을 보내 회원을 연결하세요. 회원이 상담을 신청하면 상담 요청에도 표시돼요.';

  @override
  String clientsEmptyForFilter(String filter) {
    return '$filter에 해당하는 회원이 없어요';
  }

  @override
  String get clientsEmptyForManagement => '조건에 맞는 회원이 없어요';

  @override
  String clientsMemberCount(int total) {
    return '$total명';
  }

  @override
  String clientsMemberCountFiltered(int shown, int total) {
    return '$total명 중 $shown명';
  }

  @override
  String get clientWeeklyRoutineAdherence => '주간 완료율';

  @override
  String get clientRoutineAdherenceUnmeasured => '미집계';

  @override
  String get clientsSignalDiscomfort => '통증·불편';

  @override
  String get clientsSignalRecordGap => '기록 끊김';

  @override
  String clientsSignalRecordGapDays(int days) {
    return '$days일째 기록 없음';
  }

  @override
  String get clientsSignalRecordGapLong => '30일 넘게 기록 없음';

  @override
  String get clientsSignalNoShow => '노쇼·취소 반복';

  @override
  String clientsSignalNoShowCount(int count) {
    return '노쇼·취소 $count회';
  }

  @override
  String get clientsSignalRoutineMissed => '개인운동 미수행';

  @override
  String get clientsSignalExerciseGoalLow => '운동 목표 미달';

  @override
  String clientsSignalExerciseGoalLowPercent(int percent) {
    return '운동 목표 $percent%';
  }

  @override
  String get clientsSignalCalorieOff => '칼로리 목표 이탈';

  @override
  String get clientsSignalCalorieOver => '칼로리 초과';

  @override
  String get clientsSignalCalorieUnder => '칼로리 부족';

  @override
  String get clientsSignalProteinLow => '단백질 부족';

  @override
  String clientsSignalCalorieOverPercent(int percent) {
    return '칼로리 $percent% 초과';
  }

  @override
  String clientsSignalCalorieUnderPercent(int percent) {
    return '칼로리 $percent% 부족';
  }

  @override
  String clientsSignalProteinPercent(int percent) {
    return '단백질 목표의 $percent%';
  }

  @override
  String clientsSignalRoutineMissedDays(int days) {
    return '개인운동 $days일 미수행';
  }

  @override
  String get clientsSignalUnanswered => '답장 대기';

  @override
  String get clientsAttentionClear => '관리 필요 보기 해제';

  @override
  String get memberHealthLoadFailed => '회원 정보를 불러오지 못했어요. 다시 시도해 주세요';

  @override
  String get memberHealthSaveFailed => '회원 정보를 저장하지 못했어요. 다시 시도해 주세요';

  @override
  String get memberHealthSaving => '저장 중…';

  @override
  String get memberHealthGender => '성별';

  @override
  String get memberHealthGenderUnset => '미설정';

  @override
  String get memberHealthGenderMale => '남성';

  @override
  String get memberHealthGenderFemale => '여성';

  @override
  String get memberHealthGenderOther => '기타';

  @override
  String get memberHealthHeight => '키 (cm)';

  @override
  String get memberHealthWeight => '체중 (kg)';

  @override
  String get memberHealthFocus => '건강 목표 (최대 2개)';

  @override
  String memberHealthFocusLastChanged(String who, String date) {
    return '마지막 변경: $who · $date';
  }

  @override
  String get memberHealthFocusChangedByTrainer => '트레이너';

  @override
  String get memberHealthFocusChangedByMember => '회원';

  @override
  String get healthFocusWeightLoss => '체중 감량';

  @override
  String get healthFocusStrength => '근력 향상';

  @override
  String get healthFocusFitness => '체력 강화';

  @override
  String get healthFocusPosture => '자세 교정';

  @override
  String get healthFocusRehab => '재활';

  @override
  String get healthFocusEating => '식습관 개선';

  @override
  String get healthFocusExerciseHabit => '운동 습관';

  @override
  String get healthFocusBloodPressure => '혈압 관리';

  @override
  String get memberHealthConditions => '건강상태·주의사항';

  @override
  String get memberHealthConditionsShared => '회원에게도 보여요 · 추천할 때 참고해요';

  @override
  String get memberHealthConditionsPrivateHint => '트레이너만 볼 내용은 메모에 남겨 주세요.';

  @override
  String get memberHealthDietGoal => '식단 목표';

  @override
  String get memberHealthExerciseGoal => '운동 목표';

  @override
  String get memberHealthGoalCalories => '하루 칼로리 목표 (kcal)';

  @override
  String get memberHealthGoalSodium => '하루 나트륨 목표 (mg)';

  @override
  String get memberHealthGoalSugar => '하루 당류 목표 (g)';

  @override
  String get memberHealthGoalCarbs => '하루 탄수화물 목표 (g)';

  @override
  String get memberHealthGoalProtein => '하루 단백질 목표 (g)';

  @override
  String get memberHealthGoalFat => '하루 지방 목표 (g)';

  @override
  String get memberHealthGoalBurnDaily => '하루 소모 칼로리 (kcal)';

  @override
  String get memberHealthGoalCardioWeekly => '주간 유산소 (분)';

  @override
  String get memberHealthGoalStrengthWeekly => '주간 근력 (세트)';

  @override
  String get memberHealthGoalFlexibilityWeekly => '주간 스트레칭 (분)';

  @override
  String memberHealthRange(String min, String max) {
    return '$min~$max 범위로 입력해 주세요.';
  }

  @override
  String get clientInviteTitle => '회원 연결';

  @override
  String get clientInviteIntro => '회원 앱 MY 탭의 6자리 연결 코드를 입력하면 바로 연결돼요.';

  @override
  String get clientInviteIntroImmediate =>
      '회원 앱 MY 탭의 6자리 연결 코드를 입력하면 바로 연결돼요.';

  @override
  String get clientConnectCodeLabel => '연결 코드';

  @override
  String get clientConnectCodeRequired => '6자리를 모두 입력해 주세요';

  @override
  String get clientConnectCodeInvalid => '코드가 맞지 않거나 만료됐어요. 회원에게 새 코드를 받아 주세요';

  @override
  String get clientConnectAlreadyManaged => '이미 담당하고 있는 회원이에요. 회원 목록에서 찾아 주세요';

  @override
  String get clientInviteConnectAction => '연결';

  @override
  String clientInviteConnected(String name) {
    return '$name님과 연결했어요';
  }

  @override
  String get clientInviteFailed => '요청을 보내지 못했어요. 다시 시도해 주세요';

  @override
  String get clientInvitePendingTitle => '답을 기다리는 요청';

  @override
  String get clientInvitePendingEmpty => '기다리는 요청이 없어요';

  @override
  String get clientInviteCancelAction => '요청 거두기';

  @override
  String get clientInviteCancelled => '요청을 거뒀어요';

  @override
  String get clientInviteCancelFailed => '요청을 거두지 못했어요. 다시 시도해 주세요';

  @override
  String get clientInviteConfirmPrompt => '이 회원이 맞나요?';

  @override
  String get coachTemplateNew => '새 템플릿';

  @override
  String get coachTemplateEdit => '템플릿 수정';

  @override
  String get coachTemplateDelete => '삭제';

  @override
  String get coachTemplateNameLabel => '템플릿 이름';

  @override
  String get coachTemplateGoalLabel => '목표 (예: 혈압 관리 · 초급)';

  @override
  String get coachTemplateExerciseName => '운동 이름';

  @override
  String get coachTemplateAddExercise => '운동 추가';

  @override
  String get coachTemplateSave => '저장';

  @override
  String get coachTemplateNameRequired => '템플릿 이름을 입력해 주세요';

  @override
  String get coachTemplateExerciseRequired => '운동을 하나 이상 넣어 주세요';

  @override
  String get coachTemplateExerciseNameRequired => '운동 이름을 적어 주세요';

  @override
  String get coachTemplateSaveFailed => '템플릿을 저장하지 못했어요. 다시 시도해 주세요';

  @override
  String get coachTemplateDeleteFailed => '템플릿을 삭제하지 못했어요. 다시 시도해 주세요';

  @override
  String get coachTemplateAlreadyDeleted => '이미 지워진 템플릿이에요';

  @override
  String coachTemplateDeleteConfirm(String name) {
    return '$name 템플릿을 삭제할까요?';
  }

  @override
  String get coachTemplateLoadFailed => '템플릿을 불러오지 못했어요';

  @override
  String get chatEmoteLabel => '이모티콘';

  @override
  String get chatAttachImage => '사진 첨부';

  @override
  String get chatImageUnavailable => '사진을 불러오지 못했어요';

  @override
  String get chatImageSendFailed => '사진을 보내지 못했어요. 다시 시도해 주세요';

  @override
  String get chatImageAlreadySent => '앞서 보낸 사진이 이미 전송돼 있어요. 대화를 확인해 주세요';

  @override
  String get clientTabDiet => '식단';

  @override
  String get clientTabWorkout => '운동';

  @override
  String get clientNotFound => '회원을 찾을 수 없어요';

  @override
  String get clientBackToList => '회원 목록으로';

  @override
  String get clientList => '회원 목록';

  @override
  String get metricCalories => '칼로리';

  @override
  String get metricSodium => '나트륨';

  @override
  String get metricSugar => '당류';

  @override
  String get clientDietMacrosMissing => '탄단지 기록 없음';

  @override
  String get clientDietDayTotal => '하루 합계';

  @override
  String get clientDietDayMealsFailed => '끼니 기록을 불러오지 못했어요';

  @override
  String clientDietTotalCalories(String calories) {
    return '총 ${calories}kcal';
  }

  @override
  String clientDietMacroShare(String name, int percent) {
    return '$name $percent%';
  }

  @override
  String get metricCarbs => '탄수화물';

  @override
  String get metricProtein => '단백질';

  @override
  String get metricFat => '지방';

  @override
  String get clientDormant => '휴면';

  @override
  String get clientDormantActivate => '눌러서 활성으로 전환';

  @override
  String get clientSignalLess => '접기';

  @override
  String clientSignalMore(int count) {
    return '+$count';
  }

  @override
  String get clientStatusChangeFailed => '상태를 바꾸지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get chatTooLong => '메시지가 너무 길어요 (최대 1000자)';

  @override
  String get chatSendFailed => '메시지를 보내지 못했어요. 다시 시도해 주세요';

  @override
  String get chatLoadFailed => '대화를 불러오지 못했어요';

  @override
  String get chatLoadOlder => '이전 메시지 더 보기';

  @override
  String get chatLoadOlderFailed => '이전 메시지를 불러오지 못했어요 · 다시 시도';

  @override
  String get chatPdfOpenFailed => 'PDF를 열지 못했어요. 다시 시도해 주세요';

  @override
  String get chatReportRegistered => '주간 리포트를 보냈어요';

  @override
  String get chatReportOpenInReports => '리포트 탭으로 가기';

  @override
  String get chatRoutineDelivered => '운동을 보냈어요';

  @override
  String get chatRoutineDeliveredPt => 'PT 프로그램과 개인운동을 보냈어요';

  @override
  String get chatRoutineDeliveredPersonal => '개인운동을 보냈어요';

  @override
  String get chatRoutineDeliveredAfterCancel => '취소된 PT 대신 개인운동을 보냈어요';

  @override
  String get chatRoutineDeliveredProgram => 'PT 프로그램을 보냈어요';

  @override
  String chatRoutineDeliveredMore(String names, int count) {
    return '$names 외 $count개';
  }

  @override
  String get chatInputHint => '메시지 입력...';

  @override
  String chatInsightDiscomfortTitle(String part) {
    return '$part 불편 표현 감지';
  }

  @override
  String get chatInsightBodyPartGeneral => '신체';

  @override
  String get chatInsightBodyPartKnee => '무릎';

  @override
  String get chatInsightBodyPartBack => '허리';

  @override
  String get chatInsightBodyPartAnkle => '발목';

  @override
  String get chatInsightBodyPartShoulder => '어깨';

  @override
  String get chatInsightBodyPartWrist => '손목';

  @override
  String get chatInsightBodyPartNeck => '목';

  @override
  String get chatInsightNegativeTitle => '부정적 피드백 감지';

  @override
  String get chatInsightDiscomfortDescription =>
      'AI가 불편감 호소를 감지했어요. 증상을 확인하고 다음 운동 강도를 조절해 보세요.';

  @override
  String get chatInsightNegativeDescription =>
      'AI가 운동 부담 또는 수행 어려움을 감지했어요. 원인을 확인하고 프로그램 조정을 고려해 보세요.';

  @override
  String get chatInsightAddMemo => '메모에 추가';

  @override
  String get chatInsightMemoAdded => '메모 추가됨';

  @override
  String chatInsightMemoSummaryDiscomfort(String part) {
    return '$part 불편 감지';
  }

  @override
  String get chatInsightMemoSummaryNegative => '운동 부담 감지';

  @override
  String get chatInsightMemoSaved => 'AI 감지 내용을 메모에 추가했어요.';

  @override
  String get chatInsightMemoSaveFailed => '메모에 추가하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get consultTitle => '상담 요청';

  @override
  String get consultFilterAll => '전체';

  @override
  String consultFilterPendingCount(int count) {
    return '대기 $count';
  }

  @override
  String get consultLoadMore => '지난 요청 더 보기';

  @override
  String get consultLoadFailed => '상담 요청을 불러오지 못했어요';

  @override
  String get consultRetryLater => '잠시 후 다시 시도해 주세요';

  @override
  String get consultEmptyPending => '대기 중인 상담 요청이 없어요';

  @override
  String get consultEmptyHistory => '상담 요청 이력이 없어요';

  @override
  String get consultEmptyHint => '회원이 나를 지정해 상담을 신청하면 여기에 표시돼요';

  @override
  String get consultActionFailed => '상담을 처리하지 못했어요';

  @override
  String consultApproved(String name) {
    return '$name님의 상담 요청을 승인했어요. 스케줄 탭에서 일정을 추가해 주세요.';
  }

  @override
  String consultScheduleCreated(String name) {
    return '$name님의 상담 일정을 등록했어요';
  }

  @override
  String get consultRejected => '상담 요청을 거절했어요';

  @override
  String get consultDecisionNote => '거절 사유';

  @override
  String get consultExerciseGoal => '운동 목표';

  @override
  String get consultChosenSlot => '고른 시간';

  @override
  String consultSlotDuration(int minutes) {
    return '$minutes분';
  }

  @override
  String get consultStatusCancelled => '취소됨';

  @override
  String get consultStatusCancelledByTrainer => '일정 취소로 철회';

  @override
  String get consultStatusExpired => '만료됨';

  @override
  String get consultPreferredTime => '희망 일시';

  @override
  String get consultMessage => '문의 내용';

  @override
  String get schedConsultRequest => '상담 요청 내용';

  @override
  String get consultReject => '거절';

  @override
  String get consultApprove => '승인';

  @override
  String get consultRejectTitle => '상담 요청 거절';

  @override
  String get consultRejectNotice => '입력한 사유는 회원에게 알림으로 전달돼요.';

  @override
  String get consultRejectHint => '예) 요청하신 시간에 다른 일정이 있어요.';

  @override
  String get consultStatusPending => '대기 중';

  @override
  String get consultStatusAccepted => '승인됨';

  @override
  String get workoutRecords => '운동 기록';

  @override
  String get workoutRecordsShowMore => '더 보기';

  @override
  String get workoutRecordsShowLess => '접기';

  @override
  String get workoutLoadFailed => '운동 기록을 불러오지 못했어요';

  @override
  String get workoutEmpty => '아직 운동 기록이 없어요';

  @override
  String get routinesLoadFailed => '프로그램을 불러오지 못했어요';

  @override
  String minutesShort(int minutes) {
    return '$minutes분';
  }

  @override
  String hoursShort(int hours) {
    return '$hours시간';
  }

  @override
  String secondsShort(int seconds) {
    return '$seconds초';
  }

  @override
  String get labelToday => '오늘';

  @override
  String sessionTypeAndDuration(String type, int minutes) {
    return '$type · $minutes분';
  }

  @override
  String get legendDone => '완료';

  @override
  String get clientFeedback => '회원 피드백';

  @override
  String get workoutKindPtSession => 'PT · 트레이너 지도';

  @override
  String get workoutKindAssignedRoutine => '개인운동 수행';

  @override
  String get dietLoadFailed => '식단을 불러오지 못했어요';

  @override
  String get dietEmpty => '아직 기록된 식단이 없어요';

  @override
  String get dietDayEmpty => '기록 없음';

  @override
  String get clientNutritionSummary => '영양 요약';

  @override
  String get dietCalorieIntake => '오늘 섭취 칼로리';

  @override
  String get dietAchieveRate => '달성률';

  @override
  String get consultStatusRejected => '거절됨';

  @override
  String get dateToday => '오늘';

  @override
  String get dateTomorrow => '내일';

  @override
  String get dateYesterday => '어제';

  @override
  String dateDaysAgo(int count) {
    return '$count일 전';
  }

  @override
  String historyDate(int month, int day) {
    return '$month/$day';
  }

  @override
  String historyDateRelative(String date, String relative) {
    return '$date ($relative)';
  }

  @override
  String dateMonthDayWeekday(int month, int day, String weekday) {
    return '$month/$day ($weekday)';
  }

  @override
  String datePrefixed(String prefix, String date) {
    return '$prefix · $date';
  }

  @override
  String dateMonthDay(int month, int day) {
    return '$month월 $day일';
  }

  @override
  String dateRange(String start, String end) {
    return '$start ~ $end';
  }

  @override
  String get reportsTitle => '리포트';

  @override
  String get reportsSubtitle => '주간 변화를 확인하고 회원에게 전달하세요';

  @override
  String get reportsLoadFailed => '리포트를 불러오지 못했어요';

  @override
  String get reportsNoClients => '담당 회원이 없어 리포트를 만들 수 없어요';

  @override
  String get reportsWeekly => '주간 리포트';

  @override
  String get reportsSendFailed => '리포트를 보내지 못했어요. 다시 시도해 주세요';

  @override
  String get reportsSendStaleTitle => '그사이 회원 기록이 바뀌었어요';

  @override
  String get reportsSendStaleBody =>
      '아직 보내지 않았어요. 새 수치로 다시 만든 리포트를 확인한 뒤 보내 주세요';

  @override
  String get reportsSendFeedbackFailedTitle => '회원 피드백을 불러오지 못했어요';

  @override
  String get reportsSendFeedbackFailedBody =>
      '이대로 보내면 답한 회원도 미응답으로 실려요. 다시 불러온 뒤 보내 주세요';

  @override
  String get reportsSendAlreadyDone => '이미 전송된 리포트예요. 전송 기록을 다시 불러왔어요';

  @override
  String reportsSent(String name) {
    return '$name님에게 리포트를 보냈어요';
  }

  @override
  String get reportsGoToChat => '메시지로 가기';

  @override
  String get reportsScheduleWarning => '이번 주 일정을 불러오지 못해 PT 횟수가 비어 있을 수 있어요';

  @override
  String get unitTimes => '회';

  @override
  String get unitMinutes => '분';

  @override
  String get clientPeriodToday => '오늘';

  @override
  String get clientPeriodWeek => '이번 주';

  @override
  String get clientPeriodMonth => '전체';

  @override
  String get clientPeriodAverage => '하루 평균';

  @override
  String get clientPeriodGoal => '목표';

  @override
  String get exBurnTodayTitle => '오늘 소모';

  @override
  String get exBurnWeekTitle => '이번 주 소모';

  @override
  String get exBurnAllTitle => '평균 소모';

  @override
  String exWeekOfMonthLabel(int month, int week) {
    return '$month월 $week주차 소모';
  }

  @override
  String exStreakCheer(int days) {
    return '$days일 연속 운동 중이에요!';
  }

  @override
  String get exStreakStart => '아직 연속 운동이 없어요';

  @override
  String get exTypeOther => '기타';

  @override
  String get clientPeriodEmpty => '이 기간에 기록이 없어요';

  @override
  String get unitKcal => 'kcal';

  @override
  String get clientTrendTitle => '운동 현황';

  @override
  String get clientTrendLoadFailed => '운동 추이를 불러오지 못했어요. 다시 시도해 주세요';

  @override
  String get clientTrendTodayEmpty => '오늘 기록된 운동이 없어요';

  @override
  String get clientTrendWorkoutMinutes => '운동 시간';

  @override
  String get clientTrendCaloriesBurned => '소모 칼로리';

  @override
  String get reportsPickClient => '회원 선택';

  @override
  String reportsClientWeekly(String name) {
    return '$name님 주간 리포트';
  }

  @override
  String get reportsCompletionByDay => '주간 운동 완료율';

  @override
  String get reportsNoWorkoutsThisWeek => '이번 주 운동 기록이 없어요';

  @override
  String get chartNoRecord => '기록 없음';

  @override
  String get chartNotYet => '아직 오지 않은 날';

  @override
  String chartOverGoal(String amount, String unit) {
    return '목표 초과 +$amount $unit';
  }

  @override
  String get reportsSendNeedsFeedback => '피드백을 입력하면 전송할 수 있어요';

  @override
  String reportBodyGreeting(String name, String range) {
    return '$name님, $range 주간 리포트 정리해서 보내 드려요.';
  }

  @override
  String reportBodyCompletionGood(int avg) {
    return '운동은 평균 $avg%로 잘 따라오셨어요.';
  }

  @override
  String reportBodyCompletionSteady(int avg) {
    return '운동은 평균 $avg%로 꾸준히 해 주셨어요.';
  }

  @override
  String reportBodyCompletionLow(int avg) {
    return '운동 완료율은 평균 $avg%였어요. 많이 바쁘셨나 봐요.';
  }

  @override
  String reportBodySilentDays(String days) {
    return '$days에는 기록이 하나도 없었어요. 그 요일이 늘 바쁘시면 15분짜리 짧은 프로그램으로 바꿔 둘게요.';
  }

  @override
  String reportBodySteadyDays(String days) {
    return '$days요일까지 한 번도 끊기지 않은 게 이번 주에서 가장 좋았어요.';
  }

  @override
  String reportBodySkipped(String names) {
    return '다만 $names 건너뛰셨더라고요. 컨디션 때문이었다면 다음 PT 때 말씀해 주세요. 대체 운동으로 바꿔 둘게요.';
  }

  @override
  String reportBodySodiumOver(String avg, String target, int days) {
    return '나트륨은 하루 평균 ${avg}mg이었고, 목표(${target}mg)를 넘긴 날이 $days일이었어요. 국물을 절반만 남기셔도 하루 400~500mg은 줄어요.';
  }

  @override
  String reportBodySodiumOk(String avg, String target) {
    return '나트륨은 하루 평균 ${avg}mg으로 목표(${target}mg) 안에서 잘 지키고 계세요.';
  }

  @override
  String get reportBodyPraise => '정말 잘하셨어요. 다음 주도 이 페이스 그대로 가요!';

  @override
  String get reportBodyEncourage =>
      '위 내용만 하나씩 같이 챙겨 가면 충분히 좋아질 거예요. 프로그램은 제가 조정해서 올려둘게요.';

  @override
  String get reportBodyNoRecords =>
      '이 주에는 남은 기록이 없어서 정리해 드릴 내용이 없네요. 다음 주 시작을 같이 잡아 봐요.';

  @override
  String reportBodySessionsAll(int booked) {
    return 'PT는 예약된 $booked회를 모두 진행했어요.';
  }

  @override
  String reportBodySessionsSome(int booked, int done) {
    return 'PT는 예약된 $booked회 중 $done회 진행했어요.';
  }

  @override
  String get reportBodySessionsNone => '이 주에는 진행한 PT가 없었어요.';

  @override
  String reportBodyExerciseCount(int total, int done) {
    return '배정된 개인운동 $total개 중 $done개를 완료하셨어요.';
  }

  @override
  String reportBodyMealDaysAll(int total) {
    return '식단은 $total일 모두 빠짐없이 기록해 주셨어요.';
  }

  @override
  String reportBodyMealDays(int total, int days) {
    return '식단은 $total일 중 $days일 기록해 주셨어요.';
  }

  @override
  String reportBodyCaloriesOver(
    String avg,
    String target,
    String pct,
    int days,
  ) {
    return '칼로리는 하루 평균 ${avg}kcal로 목표(${target}kcal)보다 $pct% 많았고, 목표를 넘긴 날이 $days일이었어요.';
  }

  @override
  String reportBodyCaloriesUnder(String avg, String target, String pct) {
    return '칼로리는 하루 평균 ${avg}kcal로 목표(${target}kcal)보다 $pct% 적었어요. 너무 적게 드시면 근육이 먼저 빠질 수 있어요.';
  }

  @override
  String reportBodyCaloriesNearOver(String avg, String target, int days) {
    return '칼로리는 하루 평균 ${avg}kcal로 목표(${target}kcal) 근처였지만, 목표를 넘긴 날이 $days일 있었어요.';
  }

  @override
  String reportBodyCaloriesOk(String avg, String target) {
    return '칼로리는 하루 평균 ${avg}kcal로 목표(${target}kcal)에 맞게 잘 조절해 주셨어요.';
  }

  @override
  String reportBodySugarOver(String avg, String target, int days) {
    return '당류는 하루 평균 ${avg}g이었고, 목표(${target}g)를 넘긴 날이 $days일이었어요.';
  }

  @override
  String reportBodySugarOk(String avg, String target) {
    return '당류는 하루 평균 ${avg}g으로 목표(${target}g) 안이었어요.';
  }

  @override
  String reportBodyMemberPain(String area) {
    return '$area 아프셨다고 남겨 주셨는데, 다음 PT 전에 상태를 꼭 다시 알려 주세요. 그 부위는 강도를 낮춰 둘게요.';
  }

  @override
  String get reportBodyMemberTooHard =>
      '운동이 많이 힘들었다고 남겨 주셔서, 다음 주 강도는 한 단계 낮춰 둘게요.';

  @override
  String get reportBodyMemberTooEasy =>
      '운동이 쉬웠다고 남겨 주셔서, 다음 주에는 강도를 한 단계 올려 볼게요.';

  @override
  String get reportBodyMemberNoted => '보내 주신 이번 주 피드백도 잘 읽었어요.';

  @override
  String get reportBodyNextWeek => '다음 주에는 이렇게 해 봐요.';

  @override
  String get reportTipCaloriesOver => '저녁 밥 양을 3분의 2로 줄이고, 간식은 단백질 위주로 바꿔 보세요.';

  @override
  String get reportTipCaloriesUnder =>
      '끼니를 거르지 말고, 운동한 날에는 단백질 간식을 하나 더 챙겨 주세요.';

  @override
  String get reportTipSugar => '단 음료와 디저트는 하루 한 번까지만 드셔 보세요.';

  @override
  String get reportTipSodium => '배달 음식과 가공식품은 주 2회까지로 줄여 보세요.';

  @override
  String get reportTipWorkout => '운동은 한 번에 20분이라도 주 3회를 먼저 채우는 걸 목표로 해요.';

  @override
  String get reportTipMeals => '식사는 사진 한 장이라도 매 끼니 남겨 주시면 더 정확하게 봐 드릴 수 있어요.';

  @override
  String get reportTipSessionsNone => '다음 주 PT 일정도 이번에 같이 잡아 둘게요.';

  @override
  String get reportTipSessionsMissed => '빠진 PT는 다음 주에 보강 일정으로 잡아 드릴게요.';

  @override
  String get reportTipKeep => '지금 루틴은 그대로 유지하면서, 운동 강도만 조금씩 올려 볼게요.';

  @override
  String get schedTitle => '스케줄';

  @override
  String get schedDetailTitle => '상세 일정';

  @override
  String get schedDeleteTitle => '일정 삭제';

  @override
  String schedDeleteConfirm(String time, String name) {
    return '$time $name님 PT 일정을 삭제할까요?';
  }

  @override
  String get schedDeleteFailed => '일정을 삭제하지 못했어요. 다시 시도해 주세요';

  @override
  String get schedCompleteTitle => '일정 완료';

  @override
  String schedCompleteConfirm(String time, String name) {
    return '$time $name님 PT를 완료할까요?';
  }

  @override
  String get schedCompleteFailed => '완료 처리하지 못했어요. 다시 시도해 주세요';

  @override
  String get schedGroupProgram => 'PT 프로그램';

  @override
  String get schedDetachedMember => '해제 회원';

  @override
  String get schedDetachedMemberHint => '담당이 끝난 회원이라 회원 정보는 볼 수 없어요';

  @override
  String get schedReservationLockedHint =>
      '회원이 예약한 일정이에요. 시간을 바꾸거나 지울 수 없고, 약속을 거두려면 취소해 주세요.';

  @override
  String get schedEndedLockedHint => '끝난 PT는 피드백·프로그램만 고칠 수 있어요.';

  @override
  String get schedDoneLockedHint =>
      '완료한 PT는 피드백·프로그램만 고칠 수 있어요. 날짜를 앞으로 옮기면 예정으로 되돌릴 수 있어요.';

  @override
  String get schedGroupPersonal => '개인운동';

  @override
  String get schedRoutinesGoesOnComplete => '이 PT 의 프로그램을 보낼 때 회원에게 함께 가요.';

  @override
  String get schedRoutinesNotSentYet => '아직 회원에게 가지 않았어요.';

  @override
  String get schedRoutinesSendTitle => '개인운동을 보낼까요?';

  @override
  String get schedEditRoutines => '개인운동 수정';

  @override
  String get schedEditRoutinesTitle => '개인운동 수정';

  @override
  String get schedEditRoutinesBody =>
      'PT 프로그램과 함께 나갈 개인운동이에요. 아직 보내지 않아 지금은 마음껏 고칠 수 있어요.';

  @override
  String get schedRoutinesSendBody =>
      '이 PT 는 열리지 않았지만 짜 둔 개인운동은 보낼 수 있어요. 보낸 날부터 7일 동안 회원 앱에 매일 떠요.';

  @override
  String get schedRoutinesSend => '개인운동 보내기';

  @override
  String get schedRoutinesSkip => '보내지 않음';

  @override
  String schedSendProgramWithRoutines(String date) {
    return '$date PT 프로그램 · 개인운동 보내기';
  }

  @override
  String get schedRoutineSent => '보냄';

  @override
  String get schedRoutinesSent => '개인운동을 회원에게 보냈어요.';

  @override
  String get schedRoutinesSendFailed => '개인운동을 보내지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get schedRoutinesSkipped => '보내지 않기로 했어요.';

  @override
  String get schedRoutinesSkipFailed => '보내지 않기로 처리하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get schedRoutinesLoadFailed => '개인운동을 불러오지 못했어요';

  @override
  String get schedClientUnresolved => '이 일정의 회원을 특정할 수 없어요. 회원을 골라 주세요.';

  @override
  String get schedRoutinesUpdated => '개인운동을 고쳤어요.';

  @override
  String get schedRoutinesUpdateFailed => '개인운동을 고치지 못했어요. 다시 시도해 주세요.';

  @override
  String get schedAddRoutines => '개인운동 추가';

  @override
  String get schedRoutinesAdded => '개인운동을 붙였어요.';

  @override
  String get schedNoRoutines => '개인운동 없음';

  @override
  String get schedNoRoutinesSendTitle => '개인운동 없이 보낼까요?';

  @override
  String get schedNoRoutinesSendBody =>
      '이 PT에는 개인운동이 없어요. 보낸 뒤에는 이 PT에 개인운동을 붙일 수 없어요.';

  @override
  String get schedNoRoutinesSendSkip => '개인운동 없이 보내기';

  @override
  String schedTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get schedEmptyWeek => '이번 주에는 일정이 없어요.';

  @override
  String get schedSlots => '예약 가능 시간';

  @override
  String get schedNewSession => '새 일정';

  @override
  String get schedLoadFailed => '스케줄을 불러오지 못했어요';

  @override
  String get schedEmptyDay => '이 날짜에는 일정이 없어요.\n위의 「새 일정」으로 추가해 보세요.';

  @override
  String get schedSaveFailed => '일정을 저장하지 못했어요. 다시 시도해 주세요';

  @override
  String get schedAddTitle => '새 일정 추가';

  @override
  String get schedEditTitle => '일정 수정';

  @override
  String get schedFieldClient => '회원';

  @override
  String get schedFieldType => '유형';

  @override
  String get schedFieldDate => '날짜';

  @override
  String get schedFieldDateRange => '시작 - 종료일';

  @override
  String get schedFieldTime => '시간';

  @override
  String get schedEndBeforeStart => '종료 시간은 시작 시간보다 늦어야 해요';

  @override
  String get schedReopenTitle => '예정으로 바꿀까요?';

  @override
  String get schedReopenBody =>
      '완료된 PT를 앞으로 옮기면 예정 상태로 되돌아가고, 그 완료가 남긴 운동 기록은 사라져요.';

  @override
  String get schedReopenConfirm => '예정으로 바꾸기';

  @override
  String get schedReopenPastBlocked => '완료된 PT는 미래 날짜로만 옮길 수 있어요';

  @override
  String get schedTimeRangeTitle => '시간 선택';

  @override
  String get schedTimeRangeConfirm => '확인';

  @override
  String get schedTimePickerTimeLabel => '시각';

  @override
  String get schedTimePickerEndTime => '종료 시간';

  @override
  String get schedTimePickerHour => '시';

  @override
  String get schedTimePickerMinute => '분';

  @override
  String get schedTimePickerStartHour => '시작 시';

  @override
  String get schedTimePickerStartMinute => '시작 분';

  @override
  String get schedTimePickerEndHour => '종료 시';

  @override
  String get schedTimePickerEndMinute => '종료 분';

  @override
  String get schedTimePickerPrevStep => '이전 단계';

  @override
  String get schedTimePickerNextStep => '다음 단계';

  @override
  String get schedTimePickerEndBeforeStart => '종료 시간이 시작 시간보다 빨라요';

  @override
  String schedClockHourSemantics(String hour) {
    return '$hour시';
  }

  @override
  String get schedRepeat => '반복';

  @override
  String get schedRepeatWeekly => '매주';

  @override
  String schedRepeatPreview(int count, String first, String last) {
    return '총 $count회 · $first ~ $last';
  }

  @override
  String get schedRepeatNeedsDays => '반복할 요일을 골라 주세요.';

  @override
  String get schedRepeatNeedsEndDate => '반복 종료일을 골라 주세요.';

  @override
  String get schedRepeatNoOccurrences =>
      '고른 요일이 반복 기간 안에 없어요. 요일이나 종료일을 바꿔 주세요.';

  @override
  String get schedNewNeedsClient => '담당 회원이 없어 일정을 만들 수 없어요. 회원을 먼저 연결해 주세요.';

  @override
  String get schedClientsLoading => '회원 목록을 불러오는 중이에요. 잠시 후 다시 눌러 주세요.';

  @override
  String schedRepeatConflictTitle(int total, int count) {
    return '총 $total회 중 $count개의 일정이 겹쳐요';
  }

  @override
  String schedRepeatConflictRow(String date, String time, String name) {
    return '$date $time · 기존 일정: $name';
  }

  @override
  String get schedRepeatConflictHint =>
      '겹치는 회차가 있어 아무 일정도 만들지 않았어요. 시간을 바꾸거나 겹치는 일정을 정리해 주세요.';

  @override
  String get schedOverlapTitle => '다른 일정과 시간이 겹쳐요';

  @override
  String get schedOverlapHint => '저장하지 않았어요. 시간을 바꾸거나 겹치는 일정을 옮긴 뒤 다시 저장해 주세요.';

  @override
  String get slotOverlapHint => '자리를 열지 않았어요. 다른 시간을 고르거나 겹치는 일정을 옮겨 주세요.';

  @override
  String get consultOverlapHint =>
      '회원이 고른 시간에 이미 다른 일정이 있어 승인하지 않았어요. 겹치는 일정을 옮긴 뒤 다시 승인해 주세요.';

  @override
  String get schedNote => '트레이너 피드백';

  @override
  String get schedEditNote => '피드백 수정';

  @override
  String get schedAddNote => '피드백 추가';

  @override
  String get schedNoNote => '아직 남긴 메모가 없어요';

  @override
  String get schedNoteOnlyHint => '상담은 프로그램 대신 메모로 남겨요.';

  @override
  String get schedNoteHint => '회원에게 전할 피드백을 입력하세요. 회원 특이사항은 회원 상세 메모에 남겨 주세요';

  @override
  String get schedNoteVisibleToMember => 'PT를 마치면 회원 앱에 피드백으로 보여요';

  @override
  String get schedConsultNote => '상담 메모';

  @override
  String get schedEditConsultNote => '메모 수정';

  @override
  String get schedAddConsultNote => '메모 추가';

  @override
  String get schedConsultNoteHint => '상담에서 나눈 이야기를 적어 두세요';

  @override
  String get schedConsultNotePrivate => '나만 보는 메모예요. 회원에게는 보이지 않아요.';

  @override
  String get schedAddAction => '추가';

  @override
  String get schedSaveAction => '저장';

  @override
  String get progInvalid => '운동 이름과 세트 수를 확인해 주세요';

  @override
  String get progSaveFailed => '프로그램을 저장하지 못했어요. 다시 시도해 주세요';

  @override
  String get progEditTitle => '프로그램 수정';

  @override
  String get progAddTitle => '프로그램 추가';

  @override
  String get progAddExercise => '운동 추가';

  @override
  String get progNoteHint => '회원에게 전할 피드백을 입력하세요. 회원 특이사항은 회원 상세 메모에 남겨 주세요';

  @override
  String get progSaving => '저장 중…';

  @override
  String get progSaveAction => '저장';

  @override
  String get progSaveNoteAction => '저장';

  @override
  String get progExerciseName => '운동 이름';

  @override
  String get progDeleteExercise => '운동 삭제';

  @override
  String progSetsValue(int sets) {
    return '$sets세트';
  }

  @override
  String progRepsValue(int reps) {
    return '$reps회';
  }

  @override
  String progHoldValue(int seconds) {
    return '$seconds초';
  }

  @override
  String get progEmpty => '아직 계획된 프로그램이 없어요';

  @override
  String get progEmptyHint => 'AI 추천 탭에서 프로그램을 만들어 보내거나, 메시지로 미리 조율해 보세요.';

  @override
  String schedSentTo(String name) {
    return '$name님에게 보냄';
  }

  @override
  String schedSentProgramTo(String date) {
    return '$date PT 프로그램 보내기';
  }

  @override
  String get slotPastTime => '현재보다 이후 시간만 예약 가능 시간으로 열 수 있어요.';

  @override
  String get slotOpened => '예약 가능 시간을 열었어요.';

  @override
  String get slotStartTime => '시작 시간';

  @override
  String get slotCloseTitle => '예약 가능 시간 닫기';

  @override
  String get slotCloseBody => '이미 잡힌 예약은 유지되고, 신규 예약만 멈춰요.';

  @override
  String get slotClosed => '신규 예약을 닫았어요.';

  @override
  String get slotActionFailed => '요청을 처리하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get slotManageTitle => '예약 가능 시간 관리';

  @override
  String get slotIntro => '회원이 예약할 시간을 열어요. 아래에 앞으로 열린 시간이 날짜별로 모여요.';

  @override
  String get slotOpenAction => '열기';

  @override
  String get slotReload => '다시 불러오기';

  @override
  String get slotLoadFailed => '예약 가능 시간을 불러오지 못했어요';

  @override
  String get slotEmpty => '열린 예약 가능 시간이 없어요.';

  @override
  String get slotClosedSummary => '예약 닫힘';

  @override
  String get slotBookedSummary => '예약됨';

  @override
  String get slotOverlappedSummary => '일정과 겹침';

  @override
  String get slotOverlappedHint =>
      '이 시간에 다른 일정이 있어 회원에게는 마감으로 보여요. 쓰지 않을 자리면 닫아 주세요.';

  @override
  String get slotCloseAction => '예약 닫기';

  @override
  String get myCareerInvalid => '경력은 0~80 사이의 연수로 입력해 주세요.';

  @override
  String get myProfileSaveFailed => '프로필을 저장하지 못했어요.';

  @override
  String get myGymChangeFailed => '소속 헬스장을 바꾸지 못했어요.';

  @override
  String get myTabProfile => '내 정보';

  @override
  String get myTabSettings => '설정';

  @override
  String get mySaving => '저장 중…';

  @override
  String get myEditProfile => '프로필 수정';

  @override
  String get mySaved => '변경사항이 저장됐어요';

  @override
  String get myCertifications => '자격증 · 인증';

  @override
  String get myGym => '소속 헬스장';

  @override
  String get myNotifications => '알림';

  @override
  String get myNotifNewMessage => '새 메시지 알림';

  @override
  String get myNotifNotReady => '곧 끌 수 있어요 — 지금은 항상 받아요';

  @override
  String get myNotifLoading => '알림 설정을 불러오는 중이에요';

  @override
  String get myNotifLoadFailed => '알림 설정을 불러오지 못했어요. 다시 시도해 주세요';

  @override
  String get myNotifNewMessageHint => '회원이 보낸 메시지';

  @override
  String get myAccount => '계정';

  @override
  String get myChangePassword => '비밀번호 변경';

  @override
  String get myChangePasswordHint => '현재 비밀번호를 확인한 뒤 교체해요';

  @override
  String get myChangePasswordDemo => '데모 모드에는 계정이 없어 변경할 수 없어요';

  @override
  String get myLoginAccount => '로그인 계정';

  @override
  String get mySupportTitle => '고객 지원';

  @override
  String get mySupportFaq => '자주 묻는 질문';

  @override
  String get mySupportInquiry => '1:1 문의';

  @override
  String get mySupportExternalHint => '카카오톡 채널로 연결돼요';

  @override
  String get mySupportOpenFailed => '링크를 열지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String myAppVersion(String version) {
    return 'On-Care 트레이너 · 버전 $version';
  }

  @override
  String get buildInfoDevelopment => '개발 빌드';

  @override
  String buildInfoReleasedAt(String date) {
    return '$date KST 배포';
  }

  @override
  String get myAppName => 'On-Care 트레이너';

  @override
  String get myLegalTermsTitle => '이용약관';

  @override
  String get myLegalPrivacyTitle => '개인정보 처리방침';

  @override
  String get myOpenSourceLicensesTitle => '오픈소스 라이선스';

  @override
  String get myLegalTermsEffectiveDate => '시행일 2026. 10. 03.';

  @override
  String get myLegalPrivacyEffectiveDate => '시행일 2026. 10. 27.';

  @override
  String get myLegalTermsBody =>
      '제1조 (목적)\n이 약관은 On-Care(이하 \"회사\")가 제공하는 트레이너 콘솔(이하 \"서비스\")의 이용과 관련하여 회사와 트레이너 회원(이하 \"트레이너\") 간의 권리, 의무 및 책임사항을 규정함을 목적으로 합니다.\n\n제2조 (약관의 효력 및 변경)\n① 이 약관은 서비스를 이용하는 모든 트레이너에게 효력이 발생합니다.\n② 회사는 관련 법령을 위반하지 않는 범위에서 이 약관을 변경할 수 있으며, 변경 시 적용일자와 변경 사유를 명시하여 적용일 전에 서비스 내에 공지합니다.\n③ 동의가 필요한 변경은 다시 동의를 받습니다. 트레이너는 변경된 약관에 동의하지 않으면 이용 계약을 해지할 수 있습니다.\n\n제3조 (서비스의 제공)\n회사는 담당 회원 관리, 식단·운동 기록 열람, 일정 관리, 메시지, AI 코칭 프로그램 생성, 리포트 작성 및 전송 등 트레이너의 지도 업무를 돕는 기능을 제공합니다. 서비스의 구체적인 내용은 회사의 정책에 따라 변경될 수 있습니다.\n\n제4조 (계정)\n① 트레이너 계정과 회원 계정은 분리되어 있으며, 하나의 계정으로 두 서비스를 함께 이용할 수 없습니다.\n② 트레이너는 자격증·경력 등 프로필 정보를 사실대로 입력하여야 하며, 계정 정보의 관리 책임은 트레이너에게 있습니다.\n\n제5조 (회원 신고)\n① 트레이너는 가입하고 소속 헬스장을 고르면 별도의 승인 절차 없이 회원 앱의 트레이너 목록과 상담 신청 대상에 나타나고 회원과 연결할 수 있습니다.\n② 회원은 사칭, 사실과 다른 프로필, 부적절한 메시지 등을 이유로 트레이너를 신고할 수 있으며, 회사 운영자는 신고 내용을 확인해 제9조에 따라 이용을 제한할 수 있습니다.\n\n제6조 (회원 정보 취급 의무)\n① 트레이너는 담당 관계가 성립한 회원의 식단·운동·건강 기록에 한하여 열람할 수 있습니다.\n② 열람한 정보는 상담·코칭·리포트 작성 목적으로만 이용하여야 하며, 이를 외부에 게시하거나 제3자에게 제공·유출해서는 안 됩니다.\n③ 담당 관계가 종료되면 해당 회원 정보에 대한 열람 권한도 함께 종료됩니다.\n\n제7조 (회원 쿠폰의 사용 처리)\n① 회원이 포인트로 교환한 PT 재등록 할인 쿠폰은 그 회원의 담당 트레이너와 소속 헬스장에서 쓰입니다. 트레이너와 소속 헬스장은 쿠폰에 표시된 할인을 현장에서 제공합니다.\n② 쿠폰은 트레이너 또는 헬스장 직원이 회원 휴대폰의 쿠폰 화면에서 쿠폰 종류와 유효기간을 확인한 뒤, 회원이 사용 완료를 눌러 사용합니다. 사용 처리한 쿠폰은 되돌릴 수 없습니다.\n③ 담당 관계가 끝나거나 트레이너가 탈퇴하면 그 회원의 사용 전 PT 재등록 쿠폰은 취소되고 회원에게 포인트가 돌아갑니다.\n\n제8조 (금지 행위)\n트레이너는 의료 행위에 해당하는 진단·처방을 하거나, 회원의 동의 없이 회원 정보를 서비스 밖으로 옮기는 행위를 하여서는 안 됩니다.\n\n제9조 (이용 제한)\n회사는 트레이너가 이 약관을 어기거나, 사실과 다른 프로필로 회원을 모으거나, 회원에게 피해를 주면 미리 알린 뒤 서비스 이용의 일부 또는 전부를 제한하거나 계정을 정지할 수 있습니다. 회원의 피해를 막아야 하는 등 급한 경우에는 먼저 제한한 뒤 바로 알립니다.\n\n제10조 (책임의 제한)\n서비스가 제공하는 AI 코칭 결과와 통계는 지도를 돕기 위한 참고 자료입니다. 회원에게 전달하는 지도 내용에 대한 최종 판단과 책임은 트레이너에게 있으며, 회사는 법령이 허용하는 범위 내에서 그 결과에 대하여 책임을 부담하지 않습니다.\n\n제11조 (이용 계약의 해지)\n① 트레이너는 언제든지 MY 메뉴에서 탈퇴할 수 있습니다.\n② 탈퇴하면 계정과 함께 프로필, 회원과의 대화, 배정한 루틴, 일정과 예약 가능 시간이 지워지고, 담당 회원과의 연결과 예정된 예약이 함께 종료되며 해당 회원에게 그 사실이 안내됩니다.\n③ 담당 회원의 사용 전 PT 재등록 쿠폰은 취소되고 회원에게 포인트가 돌아갑니다.\n\n제12조 (서비스의 변경과 중단)\n회사는 서비스의 내용을 바꾸거나 설비 점검·장애 등 부득이한 사유로 서비스를 일시 중단할 수 있으며, 트레이너에게 영향이 있는 경우 미리 알리고, 미리 알릴 수 없었던 경우에는 사후에 알립니다.\n\n제13조 (분쟁 해결과 관할)\n① 회사와 트레이너는 서비스와 관련한 분쟁을 원만하게 해결하기 위해 성실히 협의합니다.\n② 협의로 해결되지 않아 소송이 제기되는 경우 민사소송법에 따른 관할 법원을 관할 법원으로 합니다.\n③ 이 약관과 서비스 이용에는 대한민국 법을 적용합니다.\n\n부칙\n이 약관은 2026년 10월 3일부터 시행합니다.\n- 2026년 10월 3일: 회원 신고, 회원 쿠폰의 사용 처리, 이용 제한, 이용 계약 해지의 효과, 서비스의 변경과 중단, 분쟁 해결과 관할 조항 추가\n- 2026년 10월 1일: 제정';

  @override
  String myLegalPrivacyBody(String contact) {
    return 'On-Care(이하 \"회사\")는 「개인정보 보호법」 등 관련 법령을 준수하며, 트레이너와 회원의 개인정보를 소중히 보호합니다.\n\n1. 수집하는 개인정보 항목\n① 트레이너 가입: 이메일, 비밀번호(암호화하여 저장), 이름, 연락처.\n② 프로필과 자격 확인: 소속 헬스장, 자격증, 경력, 전문 분야 등 프로필 정보.\n③ 서비스 이용 중 남기는 정보: 회원에게 보낸 메시지와 첨부 사진, 리포트와 코칭 내용, 일정·예약 정보, 회원 메모.\n④ 자동으로 생성되는 정보: 로그인·비밀번호 변경 등 접속 기록(일시, IP 주소)과, 오류가 났을 때의 오류 내용·브라우저와 운영체제 종류·앱 버전.\n⑤ 위치 정보: 트레이너 웹은 기기의 위치정보를 받지 않습니다.\n\n2. 개인정보의 수집 및 이용 목적\n수집한 정보는 트레이너 식별과 운영자의 신고 처리와 계정 관리, 담당 회원 연결, 일정·메시지·리포트 기능 제공, 서비스 개선 및 문의 응대의 목적으로만 이용됩니다.\n\n3. 담당 회원 정보의 열람과 처리\n① 트레이너는 담당 관계가 성립한 회원에 한하여 그 회원이 기록한 식단·운동·체중 등 건강 정보를 서비스 안에서 열람할 수 있습니다.\n② 이 정보의 개인정보처리자는 회사이며, 트레이너는 회사가 정한 범위 안에서 코칭과 리포트 작성 목적으로만 이를 처리합니다. 회원의 건강정보는 민감정보로서 회원의 별도 동의와 데이터 공유 동의가 있을 때만 열람할 수 있습니다.\n③ 트레이너가 작성해 전송한 리포트와 메시지는 해당 회원에게 전달되고 서비스에 기록으로 남습니다.\n④ 담당 관계가 종료되면 해당 회원 정보에 대한 열람 권한은 즉시 회수되며, 회원은 자신의 정보 제공에 대한 동의를 언제든지 철회할 수 있습니다.\n\n4. 개인정보의 보유 및 이용 기간\n트레이너의 개인정보는 탈퇴 시까지 보유·이용하며, 탈퇴하면 8항의 절차에 따라 지체 없이 파기합니다. 다만 다음 기록은 정해진 기간 동안 보관한 뒤 파기합니다.\n- 로그인 등 접속 기록: 1년(「통신비밀보호법」상 로그인 기록 보존 의무 3개월 포함)\n- 트레이너의 회원 건강정보 열람 기록, 정보 제공 동의·철회 기록, 탈퇴 기록: 2년(「개인정보의 안전성 확보조치 기준」에 따른 처리 기록 보관)\n회원에게 전송된 리포트와 메시지는 회원의 기록이므로 회원의 보관 기간을 따릅니다.\n\n5. 개인정보의 제3자 제공\n회사는 트레이너와 회원의 동의 없이 개인정보를 외부에 제공하지 않습니다. 업무 처리를 맡기는 위탁은 6항과 7항을 따릅니다. 다만 법령에 특별한 규정이 있는 경우는 예외로 합니다.\n\n6. 개인정보 처리의 위탁\n회사는 서비스 제공을 위해 다음 업무를 외부 업체에 위탁합니다. 수탁자가 바뀌면 이 처리방침을 고쳐 알립니다.\n- Amazon Web Services, Inc.: 서버 운영, 채팅 사진·리포트 PDF 파일 보관\n- Neon: 데이터베이스 운영(계정 정보와 모든 기록 보관)\n- Google LLC: AI 코칭 프로그램·루틴 후보와 리포트 요약 생성(Gemini API)\n- Google LLC: 가입 인증 코드, 비밀번호 재설정 메일 발송(Gmail)\n- 주식회사 카카오: 헬스장 검색과 지도 표시\n- Functional Software, Inc.(Sentry): 웹·서버 오류 수집과 분석\n\n7. 개인정보의 국외 이전\n회사는 트레이너와의 계약을 이행하기 위해 다음과 같이 개인정보를 국외에서 처리·보관하도록 위탁하며, 「개인정보 보호법」 제28조의8 제1항 제3호에 따라 이 처리방침으로 알립니다. 이전은 서비스를 이용할 때마다 암호화된 네트워크로 전송하는 방법으로 이루어집니다.\n① Amazon Web Services, Inc. / 싱가포르 / 트레이너 정보와 기록 전반, 채팅 첨부 사진과 리포트 PDF / 서버 운영과 파일 보관 / 탈퇴 또는 위탁 계약 종료 시까지\n② Neon / 싱가포르 / 계정·프로필, 메시지·리포트·일정 기록 / 데이터베이스 운영 / 탈퇴 또는 위탁 계약 종료 시까지\n③ Google LLC / 미국 등 Google이 운영하는 데이터센터 소재 국가 / AI 기능을 쓸 때 입력한 코칭 조건과 담당 회원의 운동 기록·주간 리포트 수치 / AI 프로그램·요약 생성 / 요청 처리 후 수탁자의 서비스 약관에서 정한 기간\n④ Functional Software, Inc.(Sentry) / 미국 / 오류 내용, 브라우저와 운영체제 종류·앱 버전(이름·이메일·IP 주소·요청 내용은 보내지 않음) / 오류 분석 / 수탁자의 보관 기간\n⑤ Google LLC(Gmail) / 미국 등 Google이 운영하는 데이터센터 소재 국가 / 받는 사람의 이메일 주소와 메일 내용(인증 코드, 비밀번호 재설정 코드와 재설정 링크) / 가입 인증·비밀번호 재설정 메일 발송 / 발송일로부터 30일(발신 계정 보낸편지함의 사본을 30일이 지나면 삭제)\n가입 인증 코드나 비밀번호 재설정을 요청할 때에는 그 메일을 보내기 위해 ⑤로 전송됩니다. 국외 이전을 원하지 않으면 탈퇴로 거부할 수 있으나, 이 경우 서비스를 이용할 수 없습니다.\n\n8. 개인정보의 파기 절차 및 방법\n① 절차: 트레이너가 탈퇴하면 즉시 계정과 함께 프로필, 담당 회원과의 연결과 대화(첨부 사진·리포트 PDF 파일 포함), 루틴·프로그램, 일정과 예약 가능 시간, 알림을 삭제하고, 담당 회원과 예약한 회원에게 그 사실을 알립니다. 회원이 보낸 상담 요청은 회원의 기록이므로 트레이너 정보만 지운 채 남습니다. 4항에 따라 보관하는 기록은 기간이 지나면 자동으로 삭제합니다.\n② 방법: 전자적 파일 형태의 정보는 데이터베이스와 파일 저장소에서 삭제하며, 데이터베이스 복구용 백업에 남은 사본은 백업 보관 기간이 지나면 함께 사라집니다. 회사는 개인정보를 종이 문서로 처리하지 않습니다.\n\n9. 개인정보 자동 수집 장치의 설치·운영 및 거부\n회사는 광고·행태 분석을 위한 쿠키나 추적 도구를 쓰지 않습니다. 로그인 상태를 유지하기 위해 브라우저 저장소에 인증 정보를 보관하며, 로그아웃하거나 브라우저 데이터를 지우면 삭제됩니다.\n\n10. 안전성 확보 조치\n회사는 비밀번호를 암호화하여 저장하고, 회원 정보에 대한 접근 권한을 담당 관계를 기준으로 제한하며, 전송 구간을 암호화합니다. 열람 기록에는 열람한 트레이너, 대상 회원, 정보의 종류와 시각만 남기며 건강정보의 내용은 담지 않습니다. 오류 보고에서는 이름·이메일·IP 주소와 요청 내용을 지우고 보냅니다.\n\n11. 만 14세 미만 아동의 개인정보\n회사는 만 14세 미만 아동의 가입을 받지 않으며, 가입할 때 만 14세 이상인지 확인합니다.\n\n12. 이용자의 권리\n트레이너는 언제든지 자신의 개인정보를 조회·수정하거나 처리 정지 및 삭제를 요청할 수 있습니다. 프로필 수정과 탈퇴는 MY 메뉴에서 할 수 있고, 그 밖의 요청은 13항의 연락처로 보내 주시면 지체 없이 조치합니다.\n\n13. 개인정보 보호책임자\n회사는 개인정보 처리에 관한 업무를 총괄하고 관련 불만 처리와 피해 구제를 위해 개인정보 보호책임자를 지정하고 있습니다.\n- 직책: On-Care 서비스 운영팀 개인정보 보호책임자\n- 연락처: $contact\n\n14. 권익침해 구제 방법\n개인정보 침해에 대한 신고나 상담이 필요하면 다음 기관에 문의할 수 있습니다.\n- 개인정보분쟁조정위원회: 국번없이 1833-6972 (www.kopico.go.kr)\n- 개인정보침해신고센터: 국번없이 118 (privacy.kisa.or.kr)\n- 대검찰청: 국번없이 1301 (www.spo.go.kr)\n- 경찰청: 국번없이 182 (ecrm.police.go.kr)\n\n15. 처리방침의 변경\n이 처리방침을 바꾸면 시행일 전에 서비스 안에 알리며, 동의가 필요한 변경은 다시 동의를 받습니다.\n- 2026년 10월 27일: 회원 앱 처리방침 개정에 맞춘 시행일 변경(트레이너 웹의 처리 내용은 그대로)\n- 2026년 10월 14일: 메일 발송 업체(Google LLC, Gmail)의 처리 위탁과 국외 이전 추가(6항·7항)\n- 2026년 10월 5일: 개인정보 보호책임자 연락처 변경, 트레이너 웹이 위치정보를 받지 않는다는 항목 추가(1항 ⑤)\n- 2026년 10월 3일: 처리 위탁·국외 이전·파기 절차·자동 수집 장치·만 14세 미만·보호책임자·권익침해 구제 항목 추가\n- 2026년 10월 1일: 제정\n\n시행일: 2026년 10월 27일';
  }

  @override
  String get myPasswordChanged => '비밀번호를 바꿨어요';

  @override
  String myCareerYears(int years) {
    return '경력 $years년';
  }

  @override
  String myCareerYearsValue(int years) {
    return '$years년';
  }

  @override
  String get myFieldName => '이름 (계정 정보)';

  @override
  String get myFieldEmail => '이메일 (계정 정보)';

  @override
  String get myFieldPhone => '연락처';

  @override
  String get myFieldSpecialty => '전문 분야';

  @override
  String get myFieldCareer => '경력';

  @override
  String get myFieldIntro => '소개';

  @override
  String get myAddCertification => '자격증 추가...';

  @override
  String get myAdd => '추가';

  @override
  String get myStatClients => '담당 회원';

  @override
  String get myClientManagement => '회원 관리';

  @override
  String get myClientRemove => '연결 해제';

  @override
  String get myClientRemoveConfirm => '해제';

  @override
  String myClientRemoveTitle(String name) {
    return '$name 회원과 연결을 해제할까요?';
  }

  @override
  String get myClientRemoveBody =>
      '연결을 해제하면 이 회원의 스케줄, 프로그램·개인운동, 리포트, 메시지, 메모가 트레이너 화면에서 보이지 않아요. 회원 계정과 회원 앱의 기록은 그대로 남아요.';

  @override
  String get myClientRemoveSuccess => '회원과 연결을 해제했어요';

  @override
  String get myClientRemoveFailed => '연결을 해제하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get myClientManagementEmpty => '담당 회원이 없어요';

  @override
  String get myClientManagementSearchHint => '이름으로 회원 검색';

  @override
  String get myBasicInfo => '기본 정보';

  @override
  String get myStatSessionsDone => '완료 PT';

  @override
  String get myStatRoutinesSent => '프로그램 전송';

  @override
  String get myGymName => '헬스장 이름';

  @override
  String get myGymAddress => '주소';

  @override
  String get myGymHours => '운영 시간';

  @override
  String get myGymRequired => '검색 결과에서 소속 헬스장을 골라 주세요';

  @override
  String get myGymSearchLabel => '헬스장 찾기';

  @override
  String get myGymSearchHint => '헬스장 이름이나 주소';

  @override
  String get myGymSearching => '찾는 중이에요';

  @override
  String get myGymSearchEmpty => '찾는 헬스장이 없어요. 이름을 다르게 적거나 동네 이름을 붙여 보세요.';

  @override
  String get myGymSearchFailed => '헬스장을 찾지 못했어요. 잠시 뒤 다시 시도해 주세요.';

  @override
  String get myGymLocateAction => '현재 위치로 찾기';

  @override
  String get myGymNearbyCaption => '현재 위치에서 가까운 헬스장이에요. 위치는 저장하지 않아요.';

  @override
  String get myGymNearbyEmpty => '현재 위치 2km 안에서 헬스장을 찾지 못했어요. 이름으로 찾아 보세요.';

  @override
  String get myGymLocationDenied => '위치 사용을 허용하면 주변 헬스장을 찾을 수 있어요.';

  @override
  String get myGymLocationBlocked => '브라우저 사이트 설정에서 위치 사용을 허용한 뒤 다시 눌러 주세요.';

  @override
  String get myGymLocationDisabled => '기기의 위치 서비스를 켠 뒤 다시 눌러 주세요.';

  @override
  String get myGymLocationUnavailable =>
      '현재 위치를 가져오지 못했어요. 다시 시도하거나 이름으로 찾아 보세요.';

  @override
  String get myGymCurrent => '현재 소속';

  @override
  String get myGymPicked => '저장하면 이 헬스장으로 바뀌어요';

  @override
  String get myGymNone => '아직 없어요';

  @override
  String get myGymHiddenTitle => '회원에게 아직 보이지 않아요';

  @override
  String get myGymHiddenBody => '소속 헬스장을 설정해야 회원 앱의 헬스장 찾기와 상담 신청에 나와요.';

  @override
  String get myGymHiddenAction => '헬스장 설정';

  @override
  String get navAdminGroup => '운영';

  @override
  String get navAdminReports => '신고·계정 관리';

  @override
  String get adminReportsTitle => '신고·계정 관리';

  @override
  String get adminReportsSubtitle =>
      '회원이 보낸 트레이너 신고를 확인하고, 필요하면 트레이너 계정을 정지하거나 풀어요.';

  @override
  String get adminSectionReports => '신고';

  @override
  String get adminSectionTrainers => '트레이너';

  @override
  String get adminReportFilterOpen => '처리 전';

  @override
  String get adminReportFilterClosed => '처리됨';

  @override
  String get adminReportStatusResolved => '조치함';

  @override
  String get adminReportStatusDismissed => '넘김';

  @override
  String get adminReasonImpersonation => '소속·신원 사칭';

  @override
  String get adminReasonInappropriateMessage => '부적절한 메시지';

  @override
  String get adminReasonOther => '기타';

  @override
  String get adminFieldTarget => '대상';

  @override
  String get adminFieldReason => '사유';

  @override
  String get adminFieldMemo => '내용';

  @override
  String get adminFieldReportedAt => '신고일';

  @override
  String get adminFieldResolvedAt => '처리일';

  @override
  String get adminFieldOpenReports => '처리 전 신고';

  @override
  String adminOpenReportsCount(int count) {
    return '$count건';
  }

  @override
  String get adminReportsLoadFailed => '신고 목록을 불러오지 못했어요';

  @override
  String get adminReportsEmptyOpen => '처리할 신고가 없어요';

  @override
  String get adminReportsEmpty => '해당하는 신고가 없어요';

  @override
  String get adminTrainerSearchHint => '이름이나 이메일로 찾기';

  @override
  String get adminStateActive => '이용 중';

  @override
  String get adminResolve => '조치함';

  @override
  String get adminDismiss => '넘김';

  @override
  String adminResolveTitle(String name) {
    return '$name 신고를 조치함으로 닫을까요?';
  }

  @override
  String get adminResolveBody =>
      '계정 정지 같은 조치를 마친 신고를 닫아요. 신고를 닫아도 계정 상태는 바뀌지 않아요.';

  @override
  String adminDismissTitle(String name) {
    return '$name 신고를 넘길까요?';
  }

  @override
  String get adminDismissBody => '조치가 필요 없는 신고를 닫아요. 계정 상태는 바뀌지 않아요.';

  @override
  String get adminReportResolved => '신고를 조치함으로 닫았어요';

  @override
  String get adminReportDismissed => '신고를 넘겼어요';

  @override
  String get adminRefresh => '새로고침';

  @override
  String get adminFilterAll => '전체';

  @override
  String get adminStatusSuspended => '정지됨';

  @override
  String get adminTrainersLoadFailed => '트레이너 목록을 불러오지 못했어요';

  @override
  String get adminActionRetryLater => '잠시 뒤 다시 시도해 주세요.';

  @override
  String get adminTrainersEmpty => '해당하는 트레이너가 없어요';

  @override
  String get adminTrainerUnnamed => '이름 없는 트레이너';

  @override
  String get adminFieldEmail => '이메일';

  @override
  String get adminFieldGym => '소속';

  @override
  String get adminFieldSignedUp => '가입일';

  @override
  String get adminGymNone => '소속 헬스장이 없어요';

  @override
  String get adminSuspend => '계정 정지';

  @override
  String get adminUnsuspend => '정지 해제';

  @override
  String adminSuspendTitle(String name) {
    return '$name 계정을 정지할까요?';
  }

  @override
  String get adminSuspendBody =>
      '정지하면 바로 로그아웃되고 다시 로그인할 수 없어요. 담당 회원 연결은 모두 해제되어 회원에게 알림이 가고, 시작 전 PT 일정은 취소돼요. 정지를 풀어도 연결은 돌아오지 않아요.';

  @override
  String adminUnsuspendTitle(String name) {
    return '$name 계정 정지를 풀까요?';
  }

  @override
  String get adminUnsuspendBody =>
      '다시 로그인할 수 있어요. 해제된 담당 회원 연결은 회원이 다시 동의해야 이어져요.';

  @override
  String adminSuspended(String name) {
    return '$name 계정을 정지했어요';
  }

  @override
  String adminSuspendedReleased(String name, int count) {
    return '$name 계정을 정지하고 담당 회원 $count명의 연결을 해제했어요';
  }

  @override
  String adminUnsuspended(String name) {
    return '$name 계정 정지를 풀었어요';
  }

  @override
  String get adminActionFailed => '처리하지 못했어요. 잠시 뒤 다시 시도해 주세요.';

  @override
  String get myGymEditHint => '이름으로 찾아 소속 헬스장을 골라 주세요. 회원은 이 헬스장으로 트레이너님을 찾아요.';

  @override
  String get mySignOut => '로그아웃';

  @override
  String get myPwCurrentRequired => '현재 비밀번호를 입력해 주세요';

  @override
  String get myPwMismatch => '새 비밀번호가 서로 달라요';

  @override
  String get myPwChangeFailed => '비밀번호를 바꾸지 못했어요';

  @override
  String get myPwChangeRetry => '바꾸지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get myPwCurrent => '현재 비밀번호';

  @override
  String myPwNew(int min) {
    return '새 비밀번호 (영문·숫자 포함 $min자 이상)';
  }

  @override
  String get myPwConfirm => '새 비밀번호 확인';

  @override
  String get myPwChanging => '변경 중…';

  @override
  String get mySettingsSaveFailed => '설정을 저장하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get myProfileSubtitle => '담당 회원에게 보이는 내 소개와 이번 달 활동이에요';

  @override
  String get myClientsSubtitle => '담당 회원 연결을 정리해요';

  @override
  String get myAccountSubtitle => '로그인 계정과 비밀번호를 관리해요';

  @override
  String get mySupportSubtitle => '궁금한 점을 묻거나 약관을 확인해요';

  @override
  String get myWithdrawSubtitle => '탈퇴하기 전에 한 번만 확인해 주세요';

  @override
  String get myPageTitle => '내 정보 · 설정';

  @override
  String get myProfileTitle => '프로필';

  @override
  String get myEmail => '이메일';

  @override
  String get myBasicInfoHint => '담당 회원이 트레이너 소개에서 보는 정보예요';

  @override
  String get myNotificationsHint => '어떤 알림을 받을지 골라요';

  @override
  String get myAccountInfo => '계정 정보';

  @override
  String get myAccountInfoHint => '이름·이메일을 바꾸려면 고객 지원으로 문의해 주세요.';

  @override
  String get mySecurity => '보안';

  @override
  String get myDiscardTitle => '변경사항을 저장할까요?';

  @override
  String get myDiscardBody => '저장하지 않고 나가면 고친 내용이 사라져요.';

  @override
  String get myKeepEditing => '계속 수정';

  @override
  String get myDiscardAction => '저장 안 함';

  @override
  String get mySaveAndLeave => '저장하고 나가기';

  @override
  String get mySignOutConfirm => '이 브라우저에서 로그아웃할까요?';

  @override
  String get myThisMonth => '이번 달';

  @override
  String get myIntroEmpty => '아직 소개가 없어요. 프로필 수정에서 회원에게 보일 소개를 적어 주세요.';

  @override
  String get myCertsEmpty => '등록한 자격증이 없어요';

  @override
  String get myGymEmpty => '소속 헬스장이 아직 없어요. 헬스장 설정에서 골라 주세요.';

  @override
  String get myEditVisibleBody => '전문 분야·경력·소개·자격증은 회원 앱의 트레이너 소개에 그대로 나와요.';

  @override
  String get myClientManagementNoteTitle => '연결을 해제해도 회원 기록은 남아요';

  @override
  String get myClientManagementNote =>
      '회원 앱의 기록은 남아요. 다시 담당하려면 회원 탭의 회원 연결에서 회원에게 받은 연결 코드를 입력해 주세요.';

  @override
  String get myNotifConsultation => '상담 요청';

  @override
  String get myNotifConsultationHint => '상담 신청·취소, 담당 요청 수락·거절';

  @override
  String get myNotifReservation => '예약';

  @override
  String get myNotifReservationHint => '예약 신청·취소';

  @override
  String get myNotifMemberUpdates => '담당 회원 소식';

  @override
  String get myNotifMemberUpdatesHint => '주간 피드백, 목표·이름 변경, 연결 해제';

  @override
  String get myNotifKindsTitle => '받을 알림';

  @override
  String get myNotifDesktopTitle => '데스크톱 알림';

  @override
  String get myNotifDesktopHint =>
      '콘솔 탭을 열어 두면 다른 탭이나 프로그램을 쓰는 중에도 새 알림이 화면 구석에 떠요. 탭 제목의 안 읽은 수는 이 설정과 상관없이 보여요.';

  @override
  String get myNotifDesktopSwitch => '이 브라우저에서 알림 받기';

  @override
  String get myNotifDesktopGranted => '이 탭을 보고 있지 않을 때 새 알림을 띄워요';

  @override
  String get myNotifDesktopNotAsked => '켜면 브라우저가 알림을 허용할지 물어요';

  @override
  String get myNotifDesktopDenied =>
      '브라우저에서 알림이 차단돼 있어요. 주소창 왼쪽 아이콘 › 알림을 \'허용\'으로 바꾼 뒤 새로 고쳐 주세요';

  @override
  String get myNotifDesktopUnsupported =>
      '이 브라우저에서는 쓸 수 없어요. 컴퓨터의 Chrome·Edge·Whale 에서 켤 수 있어요';

  @override
  String get myNotifDesktopOsHint =>
      '알림이 보이지 않으면 컴퓨터 설정에서 이 브라우저의 알림을 켜 주세요(Mac: 시스템 설정 › 알림). 바꾼 뒤에는 브라우저를 다시 켜야 할 수 있어요.';

  @override
  String get myNotifDesktopTest => '시험 알림';

  @override
  String get myNotifDesktopTestTitle => 'On-Care 트레이너 알림이 켜졌어요';

  @override
  String get myNotifDesktopTestBody => '새 알림이 오면 이렇게 떠요';

  @override
  String get desktopAlertMessageBody => '새 메시지가 왔어요';

  @override
  String desktopAlertSummaryTitle(int count) {
    return '새 알림 $count건';
  }

  @override
  String get desktopAlertSummaryBody => '알림함에서 확인해 보세요';

  @override
  String get routineTypeCardio => '유산소';

  @override
  String get routineTypeStrength => '근력';

  @override
  String get routineTypeStretching => '스트레칭';

  @override
  String get routineTypeFlexibility => '스트레칭';

  @override
  String get routineTypeOther => '기타';

  @override
  String get routineFieldType => '운동 유형';

  @override
  String get routineFieldMinutes => '운동 시간';

  @override
  String get routineFieldTotalMinutes => '총 운동 시간';

  @override
  String get routineFieldIntensity => '운동 강도';

  @override
  String get routineFieldDate => '날짜';

  @override
  String get routineFieldExerciseName => '운동 이름';

  @override
  String get routineFieldExerciseNameHint => '예) 스쿼트, 러닝머신';

  @override
  String get routineFieldExerciseNameHintCardio => '예) 러닝머신, 실내 자전거';

  @override
  String get routineFieldExerciseNameHintStrength => '예) 스쿼트, 벤치프레스';

  @override
  String get routineFieldExerciseNameHintFlexibility => '예) 전신 스트레칭, 요가';

  @override
  String get routineFieldExerciseNameHintOther => '예) 재활 운동, 스포츠 활동';

  @override
  String get routineFieldEffect => '회원에게 보일 효과';

  @override
  String get routineFieldEffectHint => '예) 오른쪽 어깨 보호';

  @override
  String get routineFieldSets => '세트 수';

  @override
  String get routineFieldReps => '횟수';

  @override
  String get routineFieldHold => '버티는 시간';

  @override
  String get routineFieldMeasure => '재는 방법';

  @override
  String get routineFieldWeight => '중량';

  @override
  String get routineFieldCalories => '예상 소모 칼로리';

  @override
  String get routineCaloriesNeedName => '운동 이름을 적어 주세요';

  @override
  String get routineCaloriesRoughEstimate =>
      '운동 유형 평균으로 낸 어림값 · 회원이 수행하면 체중까지 반영된 값이 기록돼요';

  @override
  String get routineUnitHours => '시간';

  @override
  String get routineUnitMinutes => '분';

  @override
  String get routineUnitSets => '세트';

  @override
  String get routineUnitReps => '회';

  @override
  String get routineUnitSeconds => '초';

  @override
  String get routineUnitKg => 'kg';

  @override
  String routineKcalValue(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}kcal';
  }

  @override
  String get intensityLight => '가벼움';

  @override
  String get intensityModerate => '보통';

  @override
  String get intensityHigh => '높음';

  @override
  String get coachTitle => '프로그램';

  @override
  String get coachSubtitle => '회원별 운동 프로그램을 만들고 배정·관리하세요';

  @override
  String get coachSendFailed => '보내지 못했어요. 다시 시도해 주세요';

  @override
  String get coachSwitchClientTitle => '다른 회원으로 바꿀까요?';

  @override
  String get coachSwitchClientBody =>
      '아직 보내지 않은 작성 내용이 있어요. 회원을 바꾸면 지금 짠 프로그램과 개인운동이 사라져요.';

  @override
  String get coachSwitchClientConfirm => '바꾸기';

  @override
  String get coachDraftResumeTitle => '저장해 둔 작성 내용이 있어요';

  @override
  String coachDraftResumeBody(String name) {
    return '$name 회원에게 짜던 프로그램이 자동으로 저장되어 있어요. 이어서 쓸까요?';
  }

  @override
  String get coachDraftResume => '이어서 쓰기';

  @override
  String get coachDraftDiscard => '버리기';

  @override
  String get personalRoutineTargetLoadFailed => 'PT 일정을 불러오지 못했어요';

  @override
  String get personalRoutineStartPast => '시작일이 지나 오늘로 바꿨어요. 확인하고 다시 보내 주세요';

  @override
  String get schedRoutinesReadFailed => '붙어 있는 개인운동을 확인하지 못했어요. 다시 시도해 주세요';

  @override
  String get coachNoClients => '등록된 회원이 없어요';

  @override
  String get coachTrainerAdded => '트레이너 추가';

  @override
  String coachTemplateAdded(String name) {
    return '$name 템플릿 추가';
  }

  @override
  String coachRegisteredOn(String date) {
    return '$date 일정에 추가했어요';
  }

  @override
  String coachRegisteredAttachedExisting(String date) {
    return '$date에 이미 예정된 PT가 있어 그 PT에 프로그램만 추가됐어요 — 고른 시간 범위는 적용되지 않았어요';
  }

  @override
  String get coachGoToSchedule => '스케줄로 가기';

  @override
  String get labelTomorrow => '내일';

  @override
  String get coachTemplates => '프로그램 템플릿';

  @override
  String get coachMemberRecords => '회원 기록';

  @override
  String get coachSentHistory => '전송 이력';

  @override
  String get coachLastDelivery => '직전 전송';

  @override
  String get coachDeliveryPtWithRoutine => 'PT · 개인운동';

  @override
  String get coachDeliveryRoutineOnly => '개인운동만';

  @override
  String get coachDeliveryCancelledRoutineOnly => 'PT 취소 · 개인운동만';

  @override
  String coachDeliveryOn(String date) {
    return '$date 보냄';
  }

  @override
  String coachUnsentRoutines(int count) {
    return '아직 보내지 않은 개인운동 $count개';
  }

  @override
  String get coachUnsentRoutinesBody =>
      'PT 가 끝났는데 아직 회원에게 가지 않았어요. 스케줄에서 그 일정을 열어 보낼 수 있어요.';

  @override
  String get coachSendUnsentRoutines => '스케줄에서 보내기';

  @override
  String get coachDeliveryProgramSection => '프로그램';

  @override
  String get coachDeliveryRoutineSection => '개인운동';

  @override
  String get coachDeliveryNothing => '보낸 것 없음';

  @override
  String get coachHistoryFailed => '이력을 불러오지 못했어요';

  @override
  String get coachHistoryEmpty => '아직 보낸 프로그램이 없어요';

  @override
  String get aiOptionRecovery => '회복안';

  @override
  String get aiOptionPush => '강화안';

  @override
  String get aiGenerateFailed => 'AI로 만들지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String aiGenerateInvalidConditions(int min, int max) {
    return '생성 조건을 확인해 주세요. 총 운동 시간은 $min~$max분 사이여야 해요';
  }

  @override
  String aiGenerateMinutesHelper(int min, int max) {
    return '$min~$max분 사이로 입력해 주세요';
  }

  @override
  String get aiGenerateRateLimited => 'AI 생성을 너무 자주 요청했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get aiGenerateDailyLimit => '오늘 AI 생성 한도를 다 썼어요. 내일 다시 이용해 주세요';

  @override
  String get aiExerciseNameRequired => '운동 이름을 입력해 주세요';

  @override
  String get aiKeepOneExercise => '운동을 하나 이상 남겨 주세요';

  @override
  String get aiAnalysing => 'AI가 분석 중…';

  @override
  String get aiGenerateCandidates => '맞춤 추천안 후보 생성';

  @override
  String get aiReviewDone => '검토 완료';

  @override
  String aiRoutineFor(String name) {
    return 'AI 추천안 · $name';
  }

  @override
  String get aiAnalysedData => '회원 현황';

  @override
  String get aiGoal => '목표';

  @override
  String get aiOverTarget => ' · 목표 초과';

  @override
  String get aiRecentCompletion => '최근 완료율';

  @override
  String get aiNoCompletionData => '이번 주 기록 없음';

  @override
  String get aiCompletionLow => ' · 관리 필요';

  @override
  String get aiDietSignal => '식단 주의';

  @override
  String aiSodiumOverDaysSuffix(int days) {
    return ' · 최근 7일 중 $days일 초과';
  }

  @override
  String get aiSugarAlsoOver => ' · 당류도 초과';

  @override
  String get aiDirectionLabel => '권장 방향';

  @override
  String get aiDirectionLower => '강도 낮춤 — 최근 완료율이 낮아요';

  @override
  String get aiDirectionCardio => '유산소 비중 확대 — 나트륨 초과가 잦아요';

  @override
  String get aiDirectionLowerAndCardio => '강도 낮춤 · 유산소 비중 확대';

  @override
  String get aiDirectionKeep => '현재 강도 유지';

  @override
  String get aiDirectionNoData => '기록이 쌓이면 판단해요';

  @override
  String get aiBasisGoalLabel => '목표';

  @override
  String get aiBasisCompletionLabel => '평균 완료율';

  @override
  String aiBasisCompletionValue(int rate) {
    return '$rate%';
  }

  @override
  String get aiBasisMethodLabel => '생성 방식';

  @override
  String get aiBasisMethodRule => '규칙 기반';

  @override
  String get aiBasisMethodAi => 'AI 생성';

  @override
  String get aiBasisRequestLabel => '트레이너 요청';

  @override
  String aiBasisRequestValue(String request) {
    return '\"$request\"';
  }

  @override
  String get aiBasisConditionLabel => '생성 조건';

  @override
  String aiBasisConditionMax(int total, String intensity) {
    return '최대 $total분 · 강도 $intensity';
  }

  @override
  String aiBasisConditionValue(String conditions, String source) {
    return '$conditions ($source)';
  }

  @override
  String get aiBasisConditionByTrainer => '트레이너 지정';

  @override
  String get aiBasisConditionAuto => '기록 기반 자동';

  @override
  String get aiBasisConditionMixed => '일부 지정';

  @override
  String get aiFindingsTitle => '이번 분석에서 찾은 것';

  @override
  String aiFindingSource(String source) {
    return ' · $source';
  }

  @override
  String aiFindingAction(String action) {
    return '→ $action';
  }

  @override
  String get aiOptionNext => '연계안';

  @override
  String get aiChatEvidenceTitle => '참고한 최근 대화';

  @override
  String aiChatEvidenceLink(int count) {
    return '참고한 대화 $count줄';
  }

  @override
  String aiEditOption(String option) {
    return '$option 수정';
  }

  @override
  String get aiEditBlurb => '기존 AI 추천과 같은 방식으로 운동 이름·시간·구성을 수정할 수 있어요.';

  @override
  String get aiAddExerciseManually => '운동 직접 추가하기';

  @override
  String get aiExerciseNameExample => '예: 레그프레스 3세트';

  @override
  String get aiRegister => '추가';

  @override
  String aiReviewedSuggestion(String option) {
    return '확정한 구성 · $option';
  }

  @override
  String aiReviewSummary(int total, int count, int strength, int cardio) {
    return '총 $total분 · $count종목 · 근력 $strength · 유산소 $cardio';
  }

  @override
  String get aiReviewIntensityWarning =>
      '최근 완료율이 낮은데 강도가 높음이에요. 강도를 낮출지 확인해 주세요';

  @override
  String get aiEditsApplied => '선택하고 수정한 내용이 최종 추천 목록에 반영됐어요.';

  @override
  String get aiApplyToTemplate => '프로그램에 반영';

  @override
  String get aiAppliedToTemplate => 'AI 추천안이 프로그램에 반영됐어요.';

  @override
  String get aiStepConditions => '조건 설정';

  @override
  String get aiStepReview => '프로그램 선택';

  @override
  String get aiStepDone => '프로그램 검토';

  @override
  String get aiSkipPtProgram => '개인운동만 짜기';

  @override
  String get routineEvidenceRecentPtFeedback => '최근 PT 피드백 반영';

  @override
  String get routineEvidenceStrengthHeavy => '최근 근력 운동 비중 높음';

  @override
  String get routineEvidenceBloodPressureGoal => '혈압 관리 목표';

  @override
  String get routineEvidenceLowCardio => '최근 유산소 비중 낮음';

  @override
  String get routineEvidenceRecentRecord => '최근 운동 기록 반영';

  @override
  String get aiPlanIntensityLow => '가벼움';

  @override
  String aiPersonalStepFull(int count) {
    return '개인운동은 한 번에 $count개까지 정할 수 있어요.';
  }

  @override
  String get aiPersonalEditDone => '수정 완료';

  @override
  String aiPersonalStepBadge(int count) {
    return 'AI 제안 $count';
  }

  @override
  String aiPersonalStepIntro(String name) {
    return '최근 PT 피드백과 운동 기록을 바탕으로 $name님에게 도움이 될 개인운동을 준비했어요. 여기 남긴 것만 회원에게 가요.';
  }

  @override
  String get aiPersonalStepLoadFailed => 'AI 개인운동 제안을 불러오지 못했어요';

  @override
  String get aiPersonalStepNoSuggestion => '오늘은 AI 제안이 없어요. 아래에서 직접 더해 주세요.';

  @override
  String aiProgramExerciseRemoveBody(String name) {
    return '$name 이번 프로그램 구성에서 빼요.';
  }

  @override
  String get aiPersonalDismissTitle => '이 운동을 뺄까요?';

  @override
  String aiPersonalDismissBody(String name) {
    return '$name 이번 개인운동에서 빼요. AI 제안이면 다시 올라오지 않아요.';
  }

  @override
  String get aiPersonalDismissTooltip => '이 제안 빼기';

  @override
  String aiPersonalDismissed(String name) {
    return '$name 추천하지 않아요';
  }

  @override
  String get aiPersonalDismissFailed => '처리하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get aiStepSkipped => '건너뜀';

  @override
  String get aiStepPersonal => '개인운동';

  @override
  String get aiStepPrev => '이전';

  @override
  String get aiStepNext => '다음';

  @override
  String get aiPersonalStepTitle => 'PT 사이에 할 개인운동';

  @override
  String get aiPersonalStepTitleRoutineOnly => '이번 주 개인운동';

  @override
  String get aiPersonalStepBlurb =>
      '이 PT에 붙여 두었다가 PT를 완료할 때 회원에게 보내요. 최소 한 개를 정해 주세요.';

  @override
  String get aiPersonalStepBlurbRoutineOnly =>
      '회원이 혼자 할 운동이에요. 시작일에 PT가 있으면 그 PT에 붙고, 없으면 바로 한 주 동안 보내요. 최소 한 개를 정해 주세요.';

  @override
  String get aiPersonalStepEmpty => '아직 정한 개인운동이 없어요. 아래에서 직접 더해 주세요.';

  @override
  String get aiKeepOnePersonalRoutine => '개인운동을 최소 한 개는 정해 주세요.';

  @override
  String get aiRoutineOnlyStartDate => '시작일';

  @override
  String aiRoutineOnlyWeeklyHint(String start, String end) {
    return '$start부터 $end까지 7일간 회원 앱에 매일 떠요. 다음 주 분은 그때 다시 보내 주세요.';
  }

  @override
  String get aiRoutineOnlySend => '회원에게 보내기';

  @override
  String get aiRoutineOnlySentLabel => '보냈어요';

  @override
  String get aiRoutineOnlySent => '개인운동을 회원에게 보냈어요.';

  @override
  String get aiRoutineOnlyProgramName => '이번 주 개인운동';

  @override
  String get aiRoutineOnlyDeliveryName => '개인운동';

  @override
  String get progPersonalRoutinesWhen => '이 PT를 완료할 때 회원에게 함께 가요.';

  @override
  String get progNoRoutinesRegisterTitle => '개인운동 없이 일정을 추가할까요?';

  @override
  String get progNoRoutinesRegisterBody =>
      'PT마다 개인운동을 최소 한 개 붙여 주세요. 지금 붙이지 않으면 PT 프로그램을 보내기 전에 스케줄의 일정 상세에서 붙일 수 있어요.';

  @override
  String get progNoRoutinesRegisterSkip => '개인운동 없이 추가';

  @override
  String get progPersonalRoutinesEmpty => '아직 개인운동이 없어요. PT마다 최소 한 개를 붙여 주세요.';

  @override
  String get aiAttachTargetPt => '지금 짜는 PT에 붙일 개인운동이에요.';

  @override
  String get aiAttachRoutines => 'PT에 반영';

  @override
  String get aiAttachedLabel => '반영했어요';

  @override
  String aiRoutineTargetPt(String date, String time) {
    return '$date $time PT에 붙이기';
  }

  @override
  String aiRoutineOnlyAttachHint(String date, String time) {
    return '$date $time PT에 붙어요. 회원에게는 스케줄에서 이 PT를 보낼 때 함께 가요.';
  }

  @override
  String get aiReplaceRoutinesTitle => '이미 개인운동이 있어요';

  @override
  String aiReplaceRoutinesBody(int count, String names) {
    return '이 PT에 개인운동 $count개($names)가 붙어 있어요. 새로 짠 것으로 교체할까요?';
  }

  @override
  String get aiReplaceRoutinesConfirm => '교체';

  @override
  String programRoutineOnlyConfirmBody(
    String client,
    String start,
    String end,
  ) {
    return '$client님에게 개인운동을 보내요. $start부터 $end까지 회원 앱에 매일 떠요.';
  }

  @override
  String get progPersonalRoutinesTitle => '이 PT에 붙일 개인운동';

  @override
  String get aiStepperLabel => '맞춤 추천안 생성 진행 단계';

  @override
  String coachTemplateSummaryWithGoal(String goal, int count, String duration) {
    return '$goal · $count개 · $duration';
  }

  @override
  String get aiInsightMemoTitle => '최근 7일 확인 필요';

  @override
  String get aiInsightMemoEmpty => '최근 7일간 감지된 메모가 없어요';

  @override
  String get aiInsightMemoFailed => '감지 메모를 불러오지 못했어요';

  @override
  String aiRecentRoutineMore(String name, int count) {
    return '$name 외 $count개';
  }

  @override
  String get aiNoRecentRoutine => '기록 없음';

  @override
  String get aiRecentRoutine => '최근 운동';

  @override
  String get aiGenerateConditions => '생성 조건';

  @override
  String get aiCompareCandidates => '맞춤 추천안 후보를 비교해 보세요';

  @override
  String get aiConditionsAutoHint => '비워두면 최근 기록이나 목표를 기준으로 자동 설정돼요.';

  @override
  String get aiPromptTitle => 'AI에게 원하는 프로그램을 말해 주세요';

  @override
  String get aiPromptLabel => '요청 내용';

  @override
  String get aiPromptHint => '예: 하체 부담 적고 유산소 비중 높은 40분 프로그램 만들어줘';

  @override
  String get aiPromptBlurb =>
      '요청은 회원 데이터와 함께 AI에 전달돼요(최대 500자). 트레이너 피드백은 다음 단계에서 작성해요.';

  @override
  String get aiSourcesTitle => 'AI가 참고할 자료';

  @override
  String get aiSourcesBlurb => '고른 자료만 회원 데이터와 함께 AI에 전달돼요. 선택은 다음에도 그대로 남아요.';

  @override
  String get aiSourcePtFeedback => '최근 PT 피드백';

  @override
  String get aiSourceConsultMemo => '상담 메모';

  @override
  String get aiSourceTrainerMemo => '회원 메모(직접 작성)';

  @override
  String get aiSourceChatInsight => '채팅 감지 메모';

  @override
  String get aiSourceRecentChat => '최근 대화';

  @override
  String get aiSourceWeeklyFeedback => '회원 주간 피드백';

  @override
  String aiSourceRangeDays(int days, int count) {
    return '최근 $days일 · 최대 $count건';
  }

  @override
  String get aiSourceRangeWeeks => '이번 주 · 지난주';

  @override
  String get aiGenerateGoalBased => '목표 기반 추천안 생성';

  @override
  String get aiStatusTemplateTitle => '목표 기반 기본 추천';

  @override
  String get aiStatusTemplateBody => '아직 개인화하기엔 운동 기록이 부족해 목표를 기준으로 추천했어요.';

  @override
  String get aiStatusLearningTitle => '개인화 학습 중';

  @override
  String get aiStatusLearningBody => '최근 운동을 참고했지만 아직 반복 패턴이라 부르기엔 일러요.';

  @override
  String get aiStatusPersonalizedTitle => '최근 패턴 분석 완료';

  @override
  String aiStatusPersonalizedBody(int count, int days) {
    return '최근 $days일 · $count회 기록을 기준으로 분석했어요.';
  }

  @override
  String get aiFrequentExercisesLabel => '자주 한 운동';

  @override
  String get goalWeightLoss => '체중 감량';

  @override
  String get goalHealth => '건강 관리';

  @override
  String get goalOther => '기타';

  @override
  String get slotAm => '오전';

  @override
  String get slotPm => '오후';

  @override
  String get slotFlexible => '조율 가능';

  @override
  String get unknownMember => '알 수 없는 회원';

  @override
  String get filterAll => '전체';

  @override
  String get authErrInvalidCredentials => '이메일 또는 비밀번호가 올바르지 않아요.';

  @override
  String get authErrEmailTaken => '이미 가입된 이메일이에요.';

  @override
  String get authErrSessionExpired => '로그인이 만료됐어요. 다시 로그인해 주세요.';

  @override
  String get authErrNoSocialToken => '소셜 로그인 토큰이 없어요';

  @override
  String get authErrNetwork => '네트워크 연결을 확인해 주세요.';

  @override
  String get authErrGeneric => '로그인 중 문제가 발생했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get authErrEmptyResponse => '응답이 비어 있어요.';

  @override
  String get slotFutureOnly => '지금보다 이후 시간만 예약 가능 시간으로 열 수 있어요.';

  @override
  String get slotNotFound => '예약 가능 시간을 찾을 수 없어요.';

  @override
  String get slotTypeLockedByBooking => '이미 예약된 자리의 종류는 바꿀 수 없어요.';

  @override
  String get authErrNotTrainer => '트레이너 계정으로 로그인해 주세요.';

  @override
  String get authErrSocialEmailInUse =>
      '이 이메일로 가입한 계정이 있어요. 처음 가입한 방법으로 로그인해 주세요.';

  @override
  String get authErrTooManyAttempts => '시도가 너무 많아 잠시 막혔어요. 잠시 후 다시 시도해 주세요.';

  @override
  String authErrTooManyAttemptsMinutes(int minutes) {
    return '시도가 너무 많아 잠시 막혔어요. $minutes분 뒤에 다시 시도해 주세요.';
  }

  @override
  String get authErrSignedUpSignInFailed => '가입은 완료됐어요. 로그인해 주세요.';

  @override
  String aiTotalAndIntensity(int total, String intensity) {
    return '총 $total분 · 강도 $intensity';
  }

  @override
  String aiBulletExercise(String name, int minutes) {
    return '· $name · $minutes분 ';
  }

  @override
  String get appTitleSpaced => 'On - Care 트레이너';

  @override
  String get navNotifications => '알림';

  @override
  String get notifTitle => '알림';

  @override
  String get notifSeeAll => '전체 보기';

  @override
  String get notifGroupAll => '전체';

  @override
  String get notifGroupMessages => '메시지';

  @override
  String get notifGroupEmpty => '이 종류의 알림이 없어요';

  @override
  String get notifReadAll => '모두 읽음';

  @override
  String get notifEmpty => '아직 받은 알림이 없어요';

  @override
  String get notifLoadFailed => '알림을 불러오지 못했어요';

  @override
  String get notifLoadMore => '지난 알림 더 보기';

  @override
  String get notifLoadMoreFailed => '지난 알림을 불러오지 못했어요';

  @override
  String get notifNoEarlier => '더 지난 알림이 없어요';

  @override
  String get notifTplHealthGoalTitle => '회원 건강 목표가 바뀌었어요';

  @override
  String notifTplHealthGoalBody(String name, String goals) {
    return '$name 회원이 건강 목표를 바꿨어요: $goals';
  }

  @override
  String get notifTplHealthNotesTitle => '회원 주의사항이 바뀌었어요';

  @override
  String notifTplHealthNotesBody(String name) {
    return '$name 회원이 건강상태·주의사항을 바꿨어요';
  }

  @override
  String notifTplHealthNotesWithGoalsBody(String name) {
    return '$name 회원이 건강 목표와 건강상태·주의사항을 바꿨어요';
  }

  @override
  String get notifTplNoGoals => '목표 없음';

  @override
  String get notifTplMemberRenamedTitle => '회원 이름이 바뀌었어요';

  @override
  String notifTplMemberRenamedBody(String oldName, String newName) {
    return '$oldName 회원이 이름을 바꿨어요: $newName';
  }

  @override
  String get notifTplMemberWithdrawnTitle => '회원이 탈퇴했어요';

  @override
  String notifTplMemberWithdrawnBody(String name) {
    return '$name 회원이 탈퇴했어요.';
  }

  @override
  String get notifTplMemberDisconnectedTitle => '담당 연결이 해제됐어요';

  @override
  String notifTplMemberDisconnectedBody(String name) {
    return '$name 회원이 담당 연결을 해제했어요.';
  }

  @override
  String get notifTplConsultRequestedTitle => '새 상담 요청이 도착했어요';

  @override
  String get notifTplConsultCancelledTitle => '상담 요청이 취소됐어요';

  @override
  String get notifTplConsultBookingCancelledTitle => '확정된 상담이 취소됐어요';

  @override
  String get notifTplConsultWithdrawnTitle => '회원 탈퇴로 상담 요청이 취소됐어요';

  @override
  String get notifTplConsultWithdrawnBookedTitle => '회원 탈퇴로 확정된 상담이 취소됐어요';

  @override
  String get notifTplInviteAcceptedTitle => '담당 요청이 수락됐어요';

  @override
  String notifTplInviteAcceptedBody(String name) {
    return '$name 회원이 담당으로 연결됐어요.';
  }

  @override
  String get notifTplInviteRejectedTitle => '담당 요청이 거절됐어요';

  @override
  String notifTplInviteRejectedBody(String name) {
    return '$name 회원이 담당 요청을 거절했어요.';
  }

  @override
  String get notifTplReservationBookedTitle => '새 예약이 들어왔어요';

  @override
  String get notifTplReservationCancelledTitle => '예약이 취소됐어요';

  @override
  String notifTplMemberWithDetail(String name, String detail) {
    return '$name 회원 · $detail';
  }

  @override
  String notifTplMemberOnly(String name) {
    return '$name 회원';
  }

  @override
  String notifTplWhen(String month, String day, String time) {
    return '$month월 $day일 $time';
  }

  @override
  String notifTplMemberMessageTitle(String name) {
    return '$name 회원의 메시지';
  }

  @override
  String get notifTplMemberPhotoBody => '사진을 보냈어요';

  @override
  String notifTplWeeklyFeedbackTitle(String name) {
    return '$name 회원이 주간 피드백을 보냈어요';
  }

  @override
  String notifTplWeeklyFeedbackRevisedTitle(String name) {
    return '$name 회원이 주간 피드백을 수정했어요';
  }

  @override
  String notifTplWeeklyFeedbackPainTitle(String name) {
    return '$name 회원이 통증을 알렸어요';
  }

  @override
  String notifTplWeeklyFeedbackCondition(String value) {
    return '컨디션 $value';
  }

  @override
  String notifTplWeeklyFeedbackIntensity(String value) {
    return '운동 강도 $value';
  }

  @override
  String get notifTplWeeklyFeedbackPain => '통증 있음';

  @override
  String get notifAllRead => '모두 확인했어요';

  @override
  String get notifReadAllFailed => '읽음 처리하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String notifUnreadCount(int count) {
    return '읽지 않은 알림 $count건';
  }

  @override
  String get myDeleteAccount => '계정 탈퇴';

  @override
  String get myDeleteAction => '탈퇴';

  @override
  String get myDeleteDemo => '데모 모드에는 지울 계정이 없어요';

  @override
  String get myDeleteTitle => '계정을 탈퇴할까요?';

  @override
  String get myDeleteBody =>
      '프로필과 회원과의 대화, 보낸 PT 프로그램·개인운동, 일정과 예약 가능 시간이 지워지고, 담당 회원 연결과 예정된 예약이 종료되며 회원에게 알림이 전달돼요. 담당 회원의 사용 전 PT 재등록 쿠폰은 취소되고 포인트가 회원에게 돌아가요. 이 작업은 되돌릴 수 없어요.';

  @override
  String get myDeleteFailed => '탈퇴하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get myDeleteReauthPrompt => '본인 확인을 위해 현재 비밀번호를 입력해 주세요';

  @override
  String get myDeleteReauthWrongPassword => '현재 비밀번호가 일치하지 않아요';

  @override
  String get myDeleteReauthSocialPrompt =>
      '소셜 계정으로 가입한 계정이에요. 본인 확인을 위해 소셜 계정으로 다시 로그인해 주세요.';

  @override
  String get myDeleteReauthSocialAction => '소셜 계정으로 다시 로그인';

  @override
  String get myDeleteReauthKakao => '카카오로 다시 로그인';

  @override
  String get myDeleteReauthGoogle => '구글로 다시 로그인';

  @override
  String get myDeleteReauthSocialDone => '소셜 계정을 확인했어요. 탈퇴를 누르면 진행돼요.';

  @override
  String get myDeleteReauthSocialFailed => '소셜 계정을 확인하지 못했어요. 다시 로그인해 주세요.';

  @override
  String get myDeleteReauthSocialUnavailable =>
      '이 버전에서는 아직 소셜 계정 확인을 할 수 없어요. 고객 지원으로 문의해 주세요.';

  @override
  String get myWithdrawReasonTitle => '정말 탈퇴할까요?';

  @override
  String get myWithdrawReasonQuestion => '어떤 점이 아쉬우셨나요?';

  @override
  String get myWithdrawReasonHint => '여러 개 골라도 되고, 고르지 않아도 넘어갈 수 있어요.';

  @override
  String get myWithdrawReasonRarelyUsed => '자주 사용하지 않아요';

  @override
  String get myWithdrawReasonHardToUse => '쓰기가 불편해요';

  @override
  String get myWithdrawReasonMissingFeature => '회원 관리에 필요한 기능이 없어요';

  @override
  String get myWithdrawReasonLeavingWork => '트레이너 일을 쉬거나 그만둬요';

  @override
  String get myWithdrawReasonAlternative => '다른 도구를 쓰고 있어요';

  @override
  String get myWithdrawReasonOther => '그 밖의 이유';

  @override
  String get myWithdrawKeepTitle => '탈퇴하기 전에';

  @override
  String get myWithdrawKeepRarelyUsed =>
      '알림을 켜 두면 회원 메시지와 예약을 놓치지 않아요. 설정 › 알림에서 바꿀 수 있어요.';

  @override
  String get myWithdrawKeepHardToUse => '불편했던 점을 1:1 문의로 알려 주시면 고쳐 볼게요.';

  @override
  String get myWithdrawKeepMissingFeature =>
      '필요한 기능을 1:1 문의로 알려 주세요. 다음 개선에 반영할게요.';

  @override
  String get myWithdrawKeepLeavingWork =>
      '잠시 쉬는 거라면 계정을 그대로 두어도 돼요. 탈퇴하면 담당 회원 연결이 모두 끊겨요.';

  @override
  String get myWithdrawKeepAlternative =>
      '탈퇴하면 회원 기록·프로그램·리포트가 트레이너 화면에서 모두 사라지고 되살릴 수 없어요.';

  @override
  String get myWithdrawKeepOther => '더 나은 서비스를 위해 1:1 문의로 의견을 남겨 주시면 큰 도움이 돼요.';

  @override
  String get myWithdrawKeepDefault =>
      '탈퇴하면 담당 회원 연결과 예약이 사라지고, 회원에게 알림이 가요. 되돌릴 수 없어요.';

  @override
  String get myWithdrawNext => '다음';

  @override
  String get myWithdrawStay => '계속 사용하기';

  @override
  String get myWithdrawContinue => '탈퇴 계속';

  @override
  String get workoutKindPersonal => '개인운동';

  @override
  String workoutRoutineDay(int month, int day, String weekday) {
    return '$month/$day($weekday)';
  }

  @override
  String workoutRoutineDoneOf(int done, int total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String workoutRoutineSentUntil(String sent, String end) {
    return '$sent 보냄 · $end까지';
  }

  @override
  String workoutRoutineWeekSummary(int days, int full) {
    return '$days일 중 모두 완료 $full일';
  }

  @override
  String workoutRoutineWeekLate(String weekday, int count) {
    return '$weekday $count건 늦게';
  }

  @override
  String get workoutRoutineWeekFirstDay => '오늘 시작';

  @override
  String workoutRoutineWeekSent(String date, String names) {
    return '$date 보냄 · $names';
  }

  @override
  String workoutRoutineWeekOngoing(String names) {
    return '계속 · $names';
  }

  @override
  String workoutRoutineWeekMore(String names, int count) {
    return '$names 외 $count개';
  }

  @override
  String workoutRoutineAllCount(int count) {
    return '$count회 보냄';
  }

  @override
  String workoutRoutineAllAverage(int percent) {
    return '평균 $percent%';
  }

  @override
  String workoutRoutineAllSent(String date) {
    return '$date 보냄';
  }

  @override
  String workoutRoutineAllUntil(String date) {
    return '~$date';
  }

  @override
  String workoutRoutineAllUntilShort(String date, int days) {
    return '~$date · $days일';
  }

  @override
  String workoutRoutineAllOngoing(int day) {
    return '진행 중 · $day일째';
  }

  @override
  String get workoutRoutineAllFirstDay => '오늘 시작';

  @override
  String workoutRoutineAllRing(String date, int percent) {
    return '$date 보낸 개인운동, $percent% 완료';
  }

  @override
  String get coachRoutineAdherenceTitle => '개인운동 완료';

  @override
  String coachRoutineAdherenceCell(String date, int done, int total) {
    return '$date: $done/$total 완료';
  }

  @override
  String workoutTotalBurned(String calories) {
    return '총 소모 ${calories}kcal';
  }

  @override
  String workoutLineBurned(String calories) {
    return '소모 ${calories}kcal';
  }

  @override
  String workoutLineEstimated(String calories) {
    return '예상 소모 ${calories}kcal';
  }

  @override
  String workoutIntensityPerformed(String level) {
    return '수행 $level';
  }

  @override
  String get workoutDaySourcePt => 'PT';

  @override
  String get workoutUndatedTitle => '날짜를 알 수 없는 기록';

  @override
  String get workoutMemberLogTitle => '회원 추가';

  @override
  String get workoutDayExercisesFailed => '운동 기록을 불러오지 못했어요';

  @override
  String get searchClients => '회원 검색';

  @override
  String get searchClientsHint => '회원·목표·최근 메시지·마지막 프로그램 전송일 검색';

  @override
  String get searchClear => '검색어 지우기';

  @override
  String get searchQuickActions => '다른 탭에서 열기';

  @override
  String searchNoResults(String query) {
    return '“$query”와 일치하는 회원이 없어요';
  }

  @override
  String get searchGoClientDetail => '선택하면 회원 상세가 열려요';

  @override
  String get searchGoSchedule => '선택하면 다음 예약 날짜로 이동해요';

  @override
  String get searchGoCoaching => '선택하면 AI 코칭에 불러와요';

  @override
  String get searchGoReport => '선택하면 주간 리포트를 열어요';

  @override
  String searchDetailUnread(int count) {
    return '답장 대기 $count건';
  }

  @override
  String searchDetailMessage(String message, String time) {
    return '$message · $time';
  }

  @override
  String searchDetailNextSession(String date, String time) {
    return '다음 예약 $date $time';
  }

  @override
  String get searchDetailNoUpcoming => '예정된 예약 없음';

  @override
  String searchDetailLastRoutine(String when) {
    return '마지막 프로그램 $when';
  }

  @override
  String searchDetailCompletion(int percent) {
    return '이번 주 완료율 $percent%';
  }

  @override
  String get navOperationsGroup => '운영';

  @override
  String get navCoachingGroup => '코칭';

  @override
  String get dashTodayTasks => '오늘 할 일';

  @override
  String get dashTasksReviewed => '모두 확인했어요';

  @override
  String dashTasksNeedReview(int count) {
    return '$count개 확인 필요';
  }

  @override
  String get dashTaskProgressTitle => '할 일 진행률';

  @override
  String get dashTaskProgressToday => '오늘 할 일';

  @override
  String get dashTaskProgressCarriedOver => '지난 할 일';

  @override
  String get dashTodoConsultation => '상담';

  @override
  String get dashTodoDiet => '식단';

  @override
  String get dashTodoWorkout => '운동';

  @override
  String get dashTodoProgram => '프로그램';

  @override
  String get dashTodoReport => '리포트';

  @override
  String dashTodoConsultationSubtitle(String when) {
    return '희망 $when';
  }

  @override
  String get dashTodoCarriedOverDemoSubtitle => '어제 남긴 식단 피드백';

  @override
  String get dashTodoProgramSubtitle => '최근 보낸 프로그램 없음';

  @override
  String get dashTodoReportSubtitle => '이번 주 리포트 작성 대상';

  @override
  String get dashTaskSaveFailed => '할 일 상태를 저장하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get dashTaskLoadFailed => '할 일 상태를 불러오지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get dashTaskDayChanged => '날짜가 바뀌어 오늘 할 일로 새로 불러왔어요. 다시 눌러 주세요';

  @override
  String get dashTaskDismissTitle => '이 항목을 삭제할까요?';

  @override
  String get dashTaskDismissBody =>
      '할 일 목록에서만 사라져요. 실제 처리(상담·프로그램·리포트)는 각 화면에서 해야 해요.';

  @override
  String get dashTaskCarriedOverTitle => '지난 할 일';

  @override
  String get dashTaskCategoryDone => '완료';

  @override
  String get dashTaskCategoryEmpty => '없음';

  @override
  String dashTaskCategoryRemaining(int count) {
    return '+$count';
  }

  @override
  String dashTaskUncheckTitle(String name) {
    return '\'$name\' 완료를 취소할까요?';
  }

  @override
  String get dashTaskUncheckBody => '할 일 진행률에서도 빠져요.';

  @override
  String get dashTaskUncheckConfirm => '완료 취소';

  @override
  String get churnNoRecentFeedback => '최근 7일 트레이너 피드백 없음';

  @override
  String get navMessages => '메시지';

  @override
  String get messagesSubtitle => '회원과 코칭 내용을 주고받고 빠르게 후속 조치하세요';

  @override
  String get messagesLoadFailed => '대화 목록을 불러오지 못했어요.';

  @override
  String get messagesEmpty => '조건에 맞는 대화가 없어요.';

  @override
  String get messagesFilterAll => '전체';

  @override
  String get messagesFilterUnread => '읽지 않음';

  @override
  String get messagesFilterAttention => '관리 필요';

  @override
  String messagesFilterUnreadCount(int count) {
    return '읽지 않음 $count';
  }

  @override
  String get messagesNoPreview => '아직 대화가 없어요';

  @override
  String get messagesPreviewEmote => '이모티콘을 보냈어요';

  @override
  String get messagesPreviewPhoto => '사진';

  @override
  String get messagesTimeJustNow => '방금';

  @override
  String get messagesClientDetail => '회원 상세';

  @override
  String get messagesSelectPrompt => '왼쪽 목록에서 대화할 회원을 선택하세요.';

  @override
  String get clientQuickMessages => '메시지';

  @override
  String get clientQuickProgram => '프로그램';

  @override
  String get clientQuickReport => '리포트';

  @override
  String get clientProfileSectionTitle => '신체·목표';

  @override
  String get clientMemoDialogTitle => '메모·피드백';

  @override
  String get clientTrainerMemo => '메모';

  @override
  String get clientHealthUnset => '미입력';

  @override
  String get clientHealthTabBody => '신체';

  @override
  String get clientHealthTabFocus => '건강 목표';

  @override
  String get clientGoalPerDay => '하루 기준';

  @override
  String get clientGoalCalories => '칼로리';

  @override
  String get clientGoalSodium => '나트륨';

  @override
  String get clientGoalSugar => '당류';

  @override
  String get clientGoalCarbs => '탄수화물';

  @override
  String get clientGoalProtein => '단백질';

  @override
  String get clientGoalFat => '지방';

  @override
  String get clientGoalBurnDaily => '하루 소모 칼로리';

  @override
  String get clientGoalCardioWeekly => '주간 유산소';

  @override
  String get clientGoalStrengthWeekly => '주간 근력';

  @override
  String get clientGoalStretchWeekly => '주간 스트레칭';

  @override
  String get clientBodyHeight => '키';

  @override
  String get clientBodyWeight => '체중';

  @override
  String get clientUnitCm => 'cm';

  @override
  String get clientGoalDefaultHint =>
      '흐린 값은 회원이 목표를 세우기 전의 기본 기준이에요. 비워 두면 이 값으로 계산해요.';

  @override
  String clientGoalSuggestionDiet(
    int kcal,
    int carbs,
    int sugar,
    int protein,
    int fat,
    int sodium,
  ) {
    return '권장: ${kcal}kcal · 탄수화물 ${carbs}g · 당류 ${sugar}g · 단백질 ${protein}g · 지방 ${fat}g · 나트륨 ${sodium}mg';
  }

  @override
  String clientGoalSuggestionExercise(
    int burn,
    int cardio,
    int strength,
    int flexibility,
  ) {
    return '권장: 하루 소모 ${burn}kcal · 주 유산소 $cardio분 · 근력 $strength세트 · 스트레칭 $flexibility분';
  }

  @override
  String get clientGoalSuggestionPersonal =>
      '나이·성별·키·체중과 건강 목표로 계산했어요 (2020 한국인 영양소 섭취기준·WHO 권고)';

  @override
  String get clientGoalSuggestionFallback => '나이·키·체중이 없어 기본 기준에 건강 목표만 반영했어요';

  @override
  String get clientGoalApplySuggestion => '권장값으로 채우기';

  @override
  String get clientTrainerMemoHint => '이 회원에 대해 기억할 내용을 적어 주세요';

  @override
  String get clientTrainerMemoPrivate => '나만 보는 메모예요. 회원에게는 보이지 않아요.';

  @override
  String get clientTrainerMemoAdd => '메모 추가';

  @override
  String get clientTrainerMemoEmpty => '아직 남긴 메모가 없어요.';

  @override
  String get clientTrainerMemoFromChat => '채팅에서 감지';

  @override
  String get clientTrainerMemoLoadFailed => '메모를 불러오지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get clientTrainerMemoSaveFailed => '메모를 저장하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get clientTrainerMemoDeleteFailed => '메모를 삭제하지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get clientTrainerMemoDeleteTitle => '메모를 삭제할까요?';

  @override
  String get clientTrainerMemoDeleteBody => '삭제한 메모는 되돌릴 수 없어요.';

  @override
  String get clientExerciseMemoAdd => '메모 남기기';

  @override
  String clientExerciseMemoCount(int count) {
    return '메모 $count개';
  }

  @override
  String get clientExerciseMemoHint => '이 운동 기록에서 기억할 내용을 적어 주세요';

  @override
  String get clientExerciseMemoSaved => '메모에 남겼어요.';

  @override
  String get clientMemoTagManual => '직접 작성';

  @override
  String clientMemoTagPtSession(String date) {
    return 'PT · $date';
  }

  @override
  String clientMemoTagPersonal(String date) {
    return '개인운동 · $date';
  }

  @override
  String clientMemoTagPersonalNamed(String date, String name) {
    return '개인운동 · $date $name';
  }

  @override
  String clientMemoTagMemberLog(String date) {
    return '회원 추가 · $date';
  }

  @override
  String clientMemoTagDay(String date) {
    return '운동 기록 · $date';
  }

  @override
  String get clientMemoEdited => '수정됨';

  @override
  String get clientMemoSearchHint => '메모 검색 (본문·태그)';

  @override
  String get clientMemoSearchEmpty => '찾는 메모가 없어요.';

  @override
  String get clientMemoCategoryExercise => '운동';

  @override
  String get clientMemoCategoryDiet => '식단';

  @override
  String get clientMemoCategoryPain => '통증·부상';

  @override
  String get clientMemoCategoryLife => '생활·일정';

  @override
  String get clientMemoRecordLink => '운동 기록 연결 (선택)';

  @override
  String get clientMemoRecordNone => '연결 안 함';

  @override
  String get clientMemoRecordEmpty => '최근 14일 운동 기록이 없어요';

  @override
  String clientMemoRecordDay(String month, String day, String weekday) {
    return '$month/$day ($weekday)';
  }

  @override
  String clientMemoRecordPtSession(String date) {
    return '$date PT';
  }

  @override
  String clientMemoRecordPersonal(String date) {
    return '$date 개인운동';
  }

  @override
  String clientMemoRecordPersonalNamed(String date, String name) {
    return '$date 개인운동 · $name';
  }

  @override
  String clientMemoRecordMemberLog(String date) {
    return '$date 회원 추가';
  }

  @override
  String clientMemoRecordExerciseDay(String date) {
    return '$date 운동 기록';
  }

  @override
  String get clientMemoTabMemo => '메모';

  @override
  String get clientMemoTabFeedback => '피드백';

  @override
  String get clientFeedbackPrivate => '회원과 주고받은 피드백이에요. 누르면 쓴 자리로 가서 고칠 수 있어요.';

  @override
  String get clientFeedbackToMember => '트레이너 → 회원';

  @override
  String get clientFeedbackFromMember => '회원 → 트레이너';

  @override
  String clientFeedbackSourcePt(String date) {
    return 'PT · $date';
  }

  @override
  String clientFeedbackSourceReport(String date) {
    return '리포트 · $date 주';
  }

  @override
  String clientFeedbackSourceWeekly(String date) {
    return '주간 피드백 · $date 주';
  }

  @override
  String get clientFeedbackWeeklyNoNote => '한 줄 피드백 없음';

  @override
  String get clientFeedbackEmpty => '아직 주고받은 피드백이 없어요.';

  @override
  String get clientFeedbackLoadFailed => '피드백을 불러오지 못했어요. 잠시 후 다시 시도해 주세요';

  @override
  String get clientFeedbackSearchHint => '피드백 검색 (본문·출처·방향)';

  @override
  String get clientFeedbackSearchEmpty => '찾는 피드백이 없어요.';

  @override
  String programEditorDefaultName(String goal) {
    return '$goal 프로그램';
  }

  @override
  String get programEditorSaveUnsupported => '프로그램 이름을 입력해 주세요';

  @override
  String get programDraftSaved => '프로그램을 저장했어요';

  @override
  String programAssignConfirmAttachBody(
    String name,
    String date,
    String session,
    String selected,
  ) {
    return '$date $session에 이미 예정된 $name님의 PT에 이 프로그램이 연결돼요. 고른 시간($selected)은 적용되지 않아요.';
  }

  @override
  String programAssignConfirmChooseBody(
    String name,
    String date,
    String selected,
  ) {
    return '$date에 고른 시간($selected)과 겹치는 $name님의 PT가 여러 개예요. 프로그램을 연결할 회차를 골라 주세요. 고른 시간은 적용되지 않아요.';
  }

  @override
  String get coachAttachTargetChanged =>
      '연결할 PT 일정이 그 사이 바뀌었어요. 일정 추가를 다시 눌러 확인해 주세요';

  @override
  String get coachScheduleOverlap =>
      '고른 시간에 이미 다른 일정이 있어 등록하지 않았어요. 시간을 바꿔 다시 보내 주세요';

  @override
  String get programEditorNoExercises => '운동을 하나 이상 추가해 주세요';

  @override
  String get programEditorExerciseNameInvalid => '이름이 비었거나 100자를 넘는 운동이 있어요';

  @override
  String get programEditorRegisterDatePast => '지난 날짜예요. 오늘 이후 날짜를 골라 주세요';

  @override
  String get programEditorSending => '일정에 추가하는 중이에요';

  @override
  String get programEditorAlreadySent => '방금 보낸 구성이에요. 새 구성을 반영하면 다시 보낼 수 있어요';

  @override
  String get coachSendNetworkFailed => '네트워크 연결을 확인한 뒤 다시 시도해 주세요';

  @override
  String get coachSendClientNotFound => '담당 회원을 찾을 수 없어요. 회원 연결 상태를 확인해 주세요';

  @override
  String get coachSendInvalid => '서버가 이 일정을 받지 않았어요. 날짜·시간·운동 구성을 확인해 주세요';

  @override
  String get coachSendUnverified => '등록 결과를 확인하지 못했어요. 스케줄에서 등록 여부를 확인해 주세요';

  @override
  String programEditorSessionLimitReached(int max) {
    return '세션은 최대 $max개까지 만들 수 있어요';
  }

  @override
  String programEditorExerciseLimitReached(int max) {
    return '운동은 프로그램 전체에서 최대 $max개까지 넣을 수 있어요';
  }

  @override
  String programEditorSizeExceeded(
    int sessions,
    int maxSessions,
    int exercises,
    int maxExercises,
  ) {
    return '세션 $sessions/$maxSessions개 · 운동 $exercises/$maxExercises개 — 한도를 넘은 만큼 줄여야 일정에 추가할 수 있어요';
  }

  @override
  String get programAssignConfirmTitle => '일정에 추가할까요?';

  @override
  String programAssignConfirmBody(String name, String date, String time) {
    return '$date $time에 $name님의 PT 일정을 새로 만들고 이 프로그램을 추가해요.';
  }

  @override
  String get programEditorSaveTemplate => '템플릿 저장';

  @override
  String get programEditorAddSchedule => '일정 추가';

  @override
  String get programEditorExerciseConfig => '운동 구성';

  @override
  String get programEditorAddSession => '세션 추가';

  @override
  String get programTemplateSessionPickerTitle => '어느 세션에 추가할까요?';

  @override
  String programTemplateSessionPickerBody(String name) {
    return '\'$name\' 템플릿을 추가할 세션을 골라 주세요.';
  }

  @override
  String get programEditorAiReapplyTitle => 'AI 운동을 새 안으로 바꿀까요?';

  @override
  String programEditorAiReapplyBody(int count) {
    return '앞서 반영한 AI 운동 $count개를 새 안으로 바꿔요. 직접 추가하거나 고친 운동은 그대로 남아요.';
  }

  @override
  String get programEditorAiReapplyReplace => '바꾸기';

  @override
  String get programEditorAiReapplyAppend => '뒤에 추가';

  @override
  String programEditorSessionNameTyped(String type) {
    return '$type 세션';
  }

  @override
  String programEditorSessionNameNumbered(String type, int index) {
    return '$type 세션 $index';
  }

  @override
  String get programEditorSessionUp => '세션 위로 이동';

  @override
  String get programEditorSessionDown => '세션 아래로 이동';

  @override
  String get programEditorSessionReset => '세션 초기화';

  @override
  String get programEditorSessionResetTitle => '세션을 초기화할까요?';

  @override
  String programEditorSessionResetBody(String name) {
    return '\'$name\' 세션의 운동이 모두 지워져요. 세션 자체와 다른 세션은 그대로 남아요.';
  }

  @override
  String get programEditorSessionEmpty => '운동을 추가해 세션을 구성하세요.';

  @override
  String get programEditorAdd => '추가';

  @override
  String get programEditorAddExercise => '운동 추가';

  @override
  String get programEditorExercise => '운동';

  @override
  String get programEditorExerciseUp => '운동 위로 이동';

  @override
  String get programEditorExerciseDown => '운동 아래로 이동';

  @override
  String get programEditorExerciseMoveSession => '다른 세션으로';

  @override
  String get programEditorExerciseMoveTitle => '어느 세션으로 옮길까요?';

  @override
  String programEditorExerciseMoveBody(String name) {
    return '\'$name\' 운동을 옮길 세션을 골라 주세요.';
  }

  @override
  String get programEditorSets => '세트 수';

  @override
  String get programEditorReps => '횟수';

  @override
  String get programEditorWeight => '중량 (kg)';

  @override
  String reportsDemoSummarySteadyThisWeek(String name) {
    return '$name님은 이번 주 운동과 식단을 계획대로 잘 이어 갔어요. 지금 리듬을 지키면서 다음 주에는 운동 강도를 조금 올려 봐도 좋겠어요.';
  }

  @override
  String reportsDemoSummarySteadyPastWeek(String name) {
    return '$name님은 그 주 운동과 식단을 계획대로 잘 이어 갔어요. 이 리듬을 지키면서 운동 강도를 조금씩 올려 봐도 좋겠어요.';
  }

  @override
  String reportsDemoSummaryCompletionThisWeek(String name) {
    return '$name님은 이번 주 운동 완료율이 주춤했어요. 일정이 빠듯했는지 먼저 물어보고, 다음 주는 짧은 루틴부터 다시 붙여 보는 것을 권해 드려요.';
  }

  @override
  String reportsDemoSummaryCompletionPastWeek(String name) {
    return '$name님은 그 주 운동 완료율이 주춤했어요. 일정이 빠듯했는지 먼저 물어보고, 짧은 루틴부터 다시 붙여 보는 것을 권해 드려요.';
  }

  @override
  String reportsDemoSummarySkippedThisWeek(String name) {
    return '$name님이 이번 주 몇몇 운동을 건너뛰었어요. 통증이나 난이도 때문인지 확인하고, 대신할 동작을 함께 정해 두면 좋겠어요.';
  }

  @override
  String reportsDemoSummarySkippedPastWeek(String name) {
    return '$name님이 그 주 몇몇 운동을 건너뛰었어요. 통증이나 난이도 때문인지 확인하고, 대신할 동작을 함께 정해 두면 좋겠어요.';
  }

  @override
  String reportsDemoSummarySodiumThisWeek(String name) {
    return '$name님은 이번 주 짠 식사가 잦았어요. 국물과 가공식품을 줄이는 작은 목표 하나를 함께 정해 보세요.';
  }

  @override
  String reportsDemoSummarySodiumPastWeek(String name) {
    return '$name님은 그 주 짠 식사가 잦았어요. 국물과 가공식품을 줄이는 작은 목표 하나를 함께 정해 보세요.';
  }

  @override
  String reportsDemoSummarySugarThisWeek(String name) {
    return '$name님은 이번 주 단 음식과 음료가 잦았어요. 간식을 과일이나 견과로 바꾸는 것부터 제안해 보세요.';
  }

  @override
  String reportsDemoSummarySugarPastWeek(String name) {
    return '$name님은 그 주 단 음식과 음료가 잦았어요. 간식을 과일이나 견과로 바꾸는 것부터 제안해 보세요.';
  }

  @override
  String reportsDemoSummaryCaloriesThisWeek(String name) {
    return '$name님의 이번 주 섭취 칼로리가 목표에서 벗어났어요. 끼니를 거르거나 몰아 먹은 날이 있었는지 식단 기록을 함께 짚어 보세요.';
  }

  @override
  String reportsDemoSummaryCaloriesPastWeek(String name) {
    return '$name님의 그 주 섭취 칼로리가 목표에서 벗어났어요. 끼니를 거르거나 몰아 먹은 날이 있었는지 식단 기록을 함께 짚어 보세요.';
  }

  @override
  String reportsDemoSummaryMacroThisWeek(String name) {
    return '$name님은 이번 주 탄수화물·단백질·지방 배분이 목표와 달랐어요. 끼니 구성을 함께 점검해 균형을 맞춰 보세요.';
  }

  @override
  String reportsDemoSummaryMacroPastWeek(String name) {
    return '$name님은 그 주 탄수화물·단백질·지방 배분이 목표와 달랐어요. 끼니 구성을 함께 점검해 균형을 맞춰 보세요.';
  }

  @override
  String get reportsBackToList => '회원 목록';

  @override
  String get reportsAverageSodium => '평균 나트륨';

  @override
  String get reportsFeedbackTitle => '트레이너 피드백';

  @override
  String get reportsFeedbackDraftNote =>
      '수치에서 자동으로 채운 초안이에요. 보내기 전에 확인하고 고쳐 주세요.';

  @override
  String get reportsFeedbackUndo => '되돌리기';

  @override
  String get reportsFeedbackRedo => '다시 실행';

  @override
  String get reportsFeedbackSave => '저장';

  @override
  String get reportsFeedbackSaving => '저장 중…';

  @override
  String get reportsFeedbackSaved => '피드백 초안을 저장했어요.';

  @override
  String get reportsFeedbackSaveFailed => '초안을 저장하지 못했어요. 다시 시도해 주세요.';

  @override
  String get reportsFeedbackHint => '회원에게 전달할 코칭 피드백을 작성하세요.';

  @override
  String get reportsAiTitle => '이번 주 요약';

  @override
  String get reportsAiNextWeek => '다음 주 코칭 제안';

  @override
  String reportsAiMoreWatchpoints(int count) {
    return '외 $count건은 리포트 본문에서 확인하세요.';
  }

  @override
  String get reportsActionSodium => '국물·절임 반찬을 절반만 남기도록 안내해 주세요.';

  @override
  String reportsActionSugar(String target) {
    return '당류가 목표(${target}g)를 넘긴 날이 있어요. 음료·간식부터 짚어 주세요.';
  }

  @override
  String get reportsActionLowCompletion =>
      '프로그램 난이도를 한 단계 낮춰 완수 경험을 먼저 만들어 주세요.';

  @override
  String get reportsActionHighCompletion =>
      '페이스가 좋아요. 다음 주에는 세트 수나 중량을 한 단계 올려 보세요.';

  @override
  String reportsActionSkipped(String names) {
    return '$names 대체 운동을 준비해 다음 PT에서 맞춰 주세요.';
  }

  @override
  String reportsActionUnlogged(int days) {
    return '기록이 없는 날이 $days일이었어요. 기록 습관을 먼저 잡아 주세요.';
  }

  @override
  String reportsActionCalories(String target) {
    return '칼로리가 목표(${target}kcal)보다 적어요. 단백질 한 끼 보완을 제안해 주세요.';
  }

  @override
  String get reportsAiGenerated => 'AI 생성';

  @override
  String get reportsAiUseAsDraft => '피드백으로 가져오기';

  @override
  String get reportsAiRegenerate => '다시 생성';

  @override
  String get reportsAiFailed => '요약을 만들지 못했어요. 다시 시도해 주세요.';

  @override
  String get reportsAiDailyLimit => '오늘 AI 생성 한도를 다 썼어요. 내일 다시 이용해 주세요.';

  @override
  String get reportsPdfFallbackClient => '회원';

  @override
  String get reportsPdfDocTitle => '주간 리포트';

  @override
  String reportsPdfClient(String name) {
    return '회원  $name';
  }

  @override
  String reportsPdfPeriod(String start, String end) {
    return '기간  $start ~ $end';
  }

  @override
  String get reportsPdfSectionMetrics => '핵심 지표';

  @override
  String get reportsPdfSectionChange => '지난주 대비 변화';

  @override
  String get reportsPdfSectionTrend => '주간 추이 (월~일)';

  @override
  String get reportsPdfSectionDaily => '요일별 운동';

  @override
  String reportsPdfBullet(String label, String value) {
    return '• $label: $value';
  }

  @override
  String reportsPdfDay(String weekday, String completion, String exercises) {
    return '$weekday: $completion · $exercises';
  }

  @override
  String get reportsPdfLabelCompletion => '운동 완료율';

  @override
  String get reportsPdfLabelSessions => '완료 PT';

  @override
  String get reportsPdfLabelSessionCount => '완료 PT';

  @override
  String get reportsPdfLabelSodiumOver => '나트륨 목표 초과';

  @override
  String get reportsPdfLabelCalories => '평균 칼로리';

  @override
  String get reportsPdfLabelSugar => '평균 당류';

  @override
  String get reportsPdfLabelCaloriesShort => '칼로리';

  @override
  String get reportsPdfLabelSodiumShort => '나트륨';

  @override
  String get reportsPdfLabelSugarShort => '당류';

  @override
  String reportsPdfValuePercent(String value) {
    return '$value%';
  }

  @override
  String reportsPdfValueMg(String value) {
    return '${value}mg';
  }

  @override
  String reportsPdfValueKcal(String value) {
    return '${value}kcal';
  }

  @override
  String reportsPdfValueGram(String value) {
    return '${value}g';
  }

  @override
  String reportsPdfValueDays(String value) {
    return '$value일';
  }

  @override
  String reportsPdfValueSessions(String value) {
    return '$value회';
  }

  @override
  String reportsPdfAttendance(String done, String booked, String rate) {
    return '$done/$booked회 ($rate%)';
  }

  @override
  String get reportsPdfNoData => '미집계';

  @override
  String get reportsPdfNoFeedback => '피드백 없음';

  @override
  String a11yChartSummary(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String a11yChartEmpty(String title) {
    return '$title. 기록이 없어요';
  }

  @override
  String a11yChartPoint(String day, String value) {
    return '$day $value';
  }

  @override
  String get a11yShowPassword => '비밀번호 표시';

  @override
  String get a11yHidePassword => '비밀번호 숨기기';

  @override
  String get unitMg => 'mg';

  @override
  String get unitGram => 'g';

  @override
  String get a11yRemoveExercise => '운동 삭제';

  @override
  String get a11yRemoveCertification => '자격증 삭제';

  @override
  String get a11yPrevWeek => '지난주';

  @override
  String get a11yNextWeek => '다음 주';

  @override
  String get a11ySendMessage => '메시지 보내기';

  @override
  String get aiManualCreate => '직접 만들기';

  @override
  String get aiReturnToWizard => 'AI 추천으로 돌아가기';

  @override
  String chatDateDivider(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String coachClientDemographics(String gender, int age) {
    return '$gender · $age세';
  }

  @override
  String coachClientAge(int age) {
    return '$age세';
  }

  @override
  String get routineFormDecrease => '줄이기';

  @override
  String get routineFormIncrease => '늘리기';

  @override
  String get reportsPending => '안 보냄';

  @override
  String reportsCountPeople(int count) {
    return '$count명';
  }

  @override
  String get reportsSortLabel => '정렬';

  @override
  String get reportsSortPriority => '관리 필요 우선';

  @override
  String get reportsSortName => '이름 오름차순';

  @override
  String get reportsSortNameDescending => '이름 내림차순';

  @override
  String get reportsSentSortUnread => '안 읽은 회원 먼저';

  @override
  String reportsSendProgress(int done, int total) {
    return '$done / $total 보냄';
  }

  @override
  String reportsSendPercent(int percent) {
    return '$percent%';
  }

  @override
  String get reportsQueueAllSent => '이번 주 리포트를 모두 보냈어요';

  @override
  String get reportsSentColumn => '보냄';

  @override
  String get reportsSentColumnEmpty => '아직 보낸 리포트가 없어요';

  @override
  String get reportsSentSubtitle => '보낸 리포트 보기';

  @override
  String get reportsOpenDraft => '열기';

  @override
  String get reportsReasonUnknown => '수치를 불러오는 중';

  @override
  String reportsReasonCompletion(int percent) {
    return '완료율 $percent%';
  }

  @override
  String reportsReasonSessionDone(int count) {
    return '완료 PT $count회';
  }

  @override
  String reportsReasonSlump(int points) {
    return '주 후반 $points%p 하락';
  }

  @override
  String reportsReasonRising(int points) {
    return '주 후반 $points%p 상승';
  }

  @override
  String get reportsReasonFullLog => '7일 전량 기록';

  @override
  String get reportsReasonOnboarding => '신규 · 적응 중';

  @override
  String get reportsReasonSteady => '순조로움';

  @override
  String reportsSentOn(String date) {
    return '$date 보냄';
  }

  @override
  String get reportsSentRead => '읽음';

  @override
  String get reportsSentUnread => '안 읽음';

  @override
  String get reportsBackToWorkbench => '이번 주 리포트';

  @override
  String reportsSentHeadline(String name) {
    return '$name님에게 보낸 리포트';
  }

  @override
  String reportsSentAt(String date, String time) {
    return '$date $time 보냄';
  }

  @override
  String get reportsSentRewrite => '이 내용으로 다시 작성';

  @override
  String get reportsHistoryButton => '지난 리포트';

  @override
  String get reportsViewSent => '보기';

  @override
  String reportsHistoryTitle(String name) {
    return '$name님의 지난 리포트';
  }

  @override
  String get reportsHistoryBack => '지난 리포트';

  @override
  String get reportsHistoryUnsent => '안 보냄';

  @override
  String get reportsHistoryThisWeek => '이번 주';

  @override
  String get reportsHistoryEmpty => '아직 보낸 리포트가 없어요';

  @override
  String get reportsHistoryLoadFailed => '지난 리포트를 불러오지 못했어요';

  @override
  String get reportsHistoryMore => '더 보기';

  @override
  String get reportsHistoryMoreFailed => '더 불러오지 못했어요. 다시 눌러 주세요.';

  @override
  String reportsHistorySendCount(int count) {
    return '$count회 보냄';
  }

  @override
  String get reportsHistoryPdf => 'PDF';

  @override
  String get reportsResendTitle => '이미 보낸 리포트예요';

  @override
  String reportsResendBody(String name, String date, String time) {
    return '$name님에게 $date $time에 이 주 리포트를 보냈어요. 다시 보내면 회원에게 메시지로 한 번 더 도착해요.';
  }

  @override
  String get reportsResendConfirm => '다시 보내기';

  @override
  String get reportsSendHistoryFailed =>
      '전송 이력을 불러오지 못했어요. 이미 보낸 회원이 안 보냄으로 보일 수 있어요.';

  @override
  String get reportsStepReview => '확인';

  @override
  String get reportsStepWrite => '작성';

  @override
  String get reportsStepSend => '보내기';

  @override
  String get reportsStepPrint => '인쇄';

  @override
  String get reportsPrintNeedsPdf => '미리보기 PDF가 준비되면 인쇄할 수 있어요';

  @override
  String get reportsPrintFailed => '인쇄 창을 열지 못했어요. 다시 시도해 주세요';

  @override
  String get reportsStepperLabel => '주간 리포트 작성 진행 단계';

  @override
  String get reportsStepNext => '다음';

  @override
  String get reportsStepPrev => '이전';

  @override
  String get reportsPreviewTitle => '회원이 받는 리포트';

  @override
  String get reportsPreviewRecipient => '받는 사람';

  @override
  String get reportsPreviewWeek => '대상 주';

  @override
  String reportsPreviewDelivery(String name) {
    return '$name님에게 메시지로 PDF 파일이 전송돼요';
  }

  @override
  String get reportsPreviewEditHint => '글을 고치려면 이전을 눌러 작성 단계로 돌아가세요';

  @override
  String get reportsPreviewGenerating => '미리보기를 만드는 중이에요';

  @override
  String get reportsPreviewFailed => '미리보기를 만들지 못했어요';

  @override
  String reportsPreviewPage(int current, int total) {
    return '$current / $total쪽';
  }

  @override
  String get reportsPreviewPrevPage => '이전 쪽';

  @override
  String get reportsPreviewNextPage => '다음 쪽';

  @override
  String get reportsPreviewZoomIn => '확대';

  @override
  String get reportsPreviewZoomOut => '축소';

  @override
  String get reportsGridPtSession => 'PT';

  @override
  String reportsGridPtPerWeek(int count) {
    return '주 $count회';
  }

  @override
  String get reportsGridPersonal => '개인운동';

  @override
  String get reportsGridPersonalUnit => '수행 / 배정';

  @override
  String reportsGridDoneOfAssigned(int done, int total) {
    return '$done / $total회';
  }

  @override
  String get reportsGridMeals => '식단 기록';

  @override
  String get reportsGridMealsUnit => '기록 횟수';

  @override
  String reportsGridMealCount(int count) {
    return '$count회';
  }

  @override
  String get reportsGridCalories => '섭취 칼로리';

  @override
  String reportsGridCalorieTarget(String value) {
    return '목표 $value';
  }

  @override
  String get reportsMacroNone => '아직 끼니 기록이 없어 탄단지를 볼 수 없어요';

  @override
  String reportsMacroValueOfTarget(String name, int value, int target) {
    return '$name $value / ${target}g';
  }

  @override
  String reportsMacroShortfall(String name) {
    return '$name이 목표보다 많이 부족해요 — 피드백에서 짚어 보세요';
  }

  @override
  String get reportsMemberFeedbackTitle => '회원 주간 피드백';

  @override
  String get reportsMemberFeedbackAttention => '확인 필요';

  @override
  String get reportsMemberFeedbackNone => '아직 받지 못했어요';

  @override
  String get reportsMemberFeedbackNoneHint => '회원이 주간 피드백을 보내면 여기에 표시돼요';

  @override
  String get reportsMemberFeedbackConditionLabel => '컨디션';

  @override
  String get reportsMemberFeedbackIntensityLabel => '운동 강도';

  @override
  String get reportsMemberFeedbackPainLabel => '통증';

  @override
  String get reportsMemberFeedbackPainNone => '없음';

  @override
  String get reportsMemberFeedbackUnanswered => '미응답';

  @override
  String get reportsMemberFeedbackLoadFailed => '불러오지 못했어요';

  @override
  String get reportsMemberFeedbackLoadFailedHint =>
      '회원이 답했는지 확인하지 못했어요. 잠시 후 리포트를 다시 불러와 주세요';

  @override
  String get reportsMemberFeedbackNoteLabel => '한 줄 피드백';

  @override
  String get reportsMemberFeedbackNoteNone => '한 줄 피드백 없음';

  @override
  String reportsMemberFeedbackPainOn(String area, String date) {
    return '$area ($date)';
  }

  @override
  String get reportsMemberFeedbackConditionGreat => '아주 좋았어요';

  @override
  String get reportsMemberFeedbackConditionGood => '좋았어요';

  @override
  String get reportsMemberFeedbackConditionOk => '보통이었어요';

  @override
  String get reportsMemberFeedbackConditionTired => '지쳤어요';

  @override
  String get reportsMemberFeedbackConditionBad => '많이 안 좋았어요';

  @override
  String get reportsMemberFeedbackIntensityTooEasy => '너무 쉬웠어요';

  @override
  String get reportsMemberFeedbackIntensityRight => '딱 맞았어요';

  @override
  String get reportsMemberFeedbackIntensityHard => '조금 힘들었어요';

  @override
  String get reportsMemberFeedbackIntensityTooHard => '너무 힘들었어요';

  @override
  String get reportsTrendUnavailable => '이 주의 운동 기록을 불러오지 못했어요';

  @override
  String get reportsTrendNoGoal => '목표 없음';

  @override
  String get reportsExerciseTrend => '운동 추이';

  @override
  String get reportsWriteFromScratch => '직접 작성하기';

  @override
  String get reportsCardWeekTitle => '이번 주';

  @override
  String get reportsCardWeekSubtitle => '한 축에 겹쳐 보면 같이 무너진 날이 보여요';

  @override
  String get reportsAiSubtitle => 'AI가 수치에서 자동 작성';

  @override
  String reportsMemberFeedbackMeta(String date) {
    return '주 1회 · $date 제출';
  }

  @override
  String reportsTrendSubtitle(int weeks) {
    return '유형별 · 최근 $weeks주';
  }

  @override
  String get reportsTrendCenterLabel => '목표의';

  @override
  String reportsTrendWeeklyGoal(String goal) {
    return '주간 목표 $goal';
  }

  @override
  String reportsTrendRunDown(int weeks) {
    return '$weeks주 연속 감소';
  }

  @override
  String reportsTrendRunUp(int weeks) {
    return '$weeks주 연속 상승';
  }

  @override
  String reportsTrendVsLastWeek(String delta) {
    return '지난주 대비 $delta%';
  }

  @override
  String get reportsTrendFlat => '지난주와 비슷';

  @override
  String get reportsTrendNoHistory => '견줄 지난주가 없어요';

  @override
  String get reportsTrendRate => '주간 달성률';

  @override
  String reportsTrendAverage(int weeks) {
    return '$weeks주 평균';
  }

  @override
  String reportsTrendRateFalling(int weeks) {
    return '달성률 $weeks주 연속 하락';
  }

  @override
  String reportsTrendTracked(int count) {
    return '추적 운동 $count개 — 자동 선별됨';
  }

  @override
  String reportsTrendTrackedTimes(int count) {
    return '$count회';
  }

  @override
  String reportsCalorieThisWeekAvg(String kcal) {
    return '이번 주 평균 ${kcal}kcal';
  }

  @override
  String reportsCalorieBaselineAvg(int weeks, String kcal) {
    return '지난 $weeks주 평균 ${kcal}kcal';
  }

  @override
  String reportsGridCalorieTargetDefault(String kcal) {
    return '기본 목표 $kcal';
  }

  @override
  String get summaryBasisDefault => '기본 목표';

  @override
  String get summaryBasisPersonal => '개인 목표';

  @override
  String get summaryDirOver => '초과';

  @override
  String get summaryDirUnder => '부족';

  @override
  String summaryCompletionLow(String pct, String threshold) {
    return '운동 완료율 평균 $pct% · 기준 $threshold% 미만';
  }

  @override
  String summaryCompletionTopic(String pct) {
    return '운동 완료율 $pct%';
  }

  @override
  String summaryCompletionAvg(String pct) {
    return '운동 완료율 평균 $pct%';
  }

  @override
  String summarySkipped(String names) {
    return '건너뛴 운동: $names';
  }

  @override
  String summarySkippedTopic(String count) {
    return '건너뛴 운동 $count가지';
  }

  @override
  String summarySodium(String avg, String basis, String target, String days) {
    return '나트륨 평균 ${avg}mg · $basis ${target}mg 초과 $days일';
  }

  @override
  String summarySodiumOverTopic(String days) {
    return '나트륨 목표 초과 $days일';
  }

  @override
  String summarySodiumAvgTopic(String avg) {
    return '나트륨 평균 ${avg}mg';
  }

  @override
  String summarySugar(String avg, String basis, String target, String days) {
    return '당류 평균 ${avg}g · $basis ${target}g 초과 $days일';
  }

  @override
  String summarySugarOverTopic(String days) {
    return '당류 목표 초과 $days일';
  }

  @override
  String summarySugarAvgTopic(String avg) {
    return '당류 평균 ${avg}g';
  }

  @override
  String summaryCalories(
    String avg,
    String basis,
    String target,
    String direction,
    String pct,
  ) {
    return '칼로리 평균 ${avg}kcal · $basis ${target}kcal 대비 $direction $pct%';
  }

  @override
  String summaryCaloriesTopic(String direction) {
    return '칼로리 $direction';
  }

  @override
  String summaryCaloriesAvg(String avg) {
    return '칼로리 평균 ${avg}kcal';
  }

  @override
  String summaryMacro(
    String label,
    String avg,
    String target,
    String direction,
    String pct,
  ) {
    return '$label 평균 ${avg}g · 개인 목표 ${target}g 대비 $direction $pct%';
  }

  @override
  String summaryMacroTopic(String label, String direction) {
    return '$label $direction';
  }

  @override
  String summaryMorePoints(String count) {
    return '외 $count건 — 리포트 본문에서 확인';
  }

  @override
  String summaryHeadlineNoData(String name) {
    return '$name 회원은 그 주 기록이 없어 다음 주 시작을 함께 잡아 주세요.';
  }

  @override
  String summaryHeadlineSteady(String name) {
    return '$name 회원은 기록이 목표 범위 안에 있어 지금 강도를 유지해도 좋아요.';
  }

  @override
  String summaryHeadlineRest(String count) {
    return ' 그 밖에 $count가지도 함께 보세요.';
  }

  @override
  String summaryHeadlineGoodCare(
    String name,
    String kept,
    String top,
    String rest,
  ) {
    return '$name 회원은 $kept 잘 지켰고, 다음 주는 $top 함께 챙기면 좋겠어요.$rest';
  }

  @override
  String summaryHeadlineNeedsAdjust(String name, String top, String rest) {
    return '$name 회원은 $top 목표를 벗어나 다음 주 조정이 필요해요.$rest';
  }

  @override
  String get reportsPdfFileSuffix => '주간리포트';

  @override
  String get clientDietAnalysisTitle => '식단 분석';

  @override
  String get clientDietAnalysisTodayEmpty => '오늘 식단 기록이 아직 없어요.';

  @override
  String clientDietAnalysisTodayOver(
    String slot,
    String food,
    String foodValue,
    String nutrient,
    String value,
    String target,
    String ratio,
  ) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    String _temp1 = intl.Intl.selectLogic(nutrient, {
      'sodium': '나트륨이',
      'sugar': '당류가',
      'other': '칼로리가',
    });
    return '$_temp0에 먹은 $food($foodValue) 때문에 오늘 $_temp1 $value까지 올라 목표 $target의 $ratio배가 됐어요.';
  }

  @override
  String clientDietAnalysisTodayOverMeal(
    String slot,
    String foodValue,
    String nutrient,
    String value,
    String target,
    String ratio,
  ) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    String _temp1 = intl.Intl.selectLogic(nutrient, {
      'sodium': '나트륨이',
      'sugar': '당류가',
      'other': '칼로리가',
    });
    return '$_temp0 식사($foodValue) 때문에 오늘 $_temp1 $value까지 올라 목표 $target의 $ratio배가 됐어요.';
  }

  @override
  String clientDietAnalysisTodayProteinShort(String value, String gap) {
    return '단백질은 $value으로 목표보다 $gap 부족해요.';
  }

  @override
  String clientDietAnalysisTodayProteinChronic(
    String value,
    String gap,
    String avg,
  ) {
    return '단백질은 $value으로 목표보다 $gap 모자라고, 최근 4주 평균도 하루 $avg이라 꾸준히 부족한 편이에요.';
  }

  @override
  String clientDietAnalysisTodayMissing(String slot) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '$_temp0 기록이 아직 없어요.';
  }

  @override
  String clientDietAnalysisTodayGood(String kcal) {
    return '오늘 $kcal, 목표 안에서 고르게 드셨어요.';
  }

  @override
  String get clientDietAnalysisWeekEmpty => '이번 주 식단 기록이 아직 없어요.';

  @override
  String clientDietAnalysisWeekSkipBreakfast(
    String scope,
    int logged,
    int days,
  ) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'last': '지난주',
      'other': '이번 주',
    });
    return '$_temp0 기록한 $logged일 중 $days일 아침을 걸렀어요.';
  }

  @override
  String clientDietAnalysisWeekSkipBreakfastSnack(
    String scope,
    int logged,
    int days,
    int snackDays,
  ) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'last': '지난주',
      'other': '이번 주',
    });
    return '$_temp0 기록한 $logged일 중 $days일 아침을 걸렀고, 그중 $snackDays일은 간식으로 채웠어요.';
  }

  @override
  String clientDietAnalysisWeekOver(
    String scope,
    int logged,
    int days,
    String nutrient,
  ) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'last': '지난주',
      'other': '이번 주',
    });
    String _temp1 = intl.Intl.selectLogic(nutrient, {
      'sodium': '나트륨이',
      'sugar': '당류가',
      'other': '칼로리가',
    });
    return '$_temp0 기록한 $logged일 중 $days일 $_temp1 목표를 넘었어요.';
  }

  @override
  String clientDietAnalysisWeekCause(
    String weekday,
    String slot,
    String food,
    String foodValue,
  ) {
    String _temp0 = intl.Intl.selectLogic(weekday, {
      '0': '월요일',
      '1': '화요일',
      '2': '수요일',
      '3': '목요일',
      '4': '금요일',
      '5': '토요일',
      'other': '일요일',
    });
    String _temp1 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '$_temp0 $_temp1에 먹은 $food($foodValue) 영향이 가장 컸어요.';
  }

  @override
  String clientDietAnalysisWeekProteinShort(
    String scope,
    int logged,
    int days,
  ) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'last': '지난주',
      'other': '이번 주',
    });
    return '$_temp0 기록한 $logged일 중 $days일 단백질이 목표의 80%에 못 미쳤어요.';
  }

  @override
  String clientDietAnalysisWeekGood(String scope, int days) {
    String _temp0 = intl.Intl.selectLogic(scope, {
      'last': '지난주',
      'other': '이번 주',
    });
    return '$_temp0 기록한 $days일 모두 목표 안에서 드셨어요.';
  }

  @override
  String clientDietAnalysisWeekBreakfastSnackFood(String food, int count) {
    return '아침 대신 먹은 것은 $food $count회가 가장 많았어요.';
  }

  @override
  String clientDietAnalysisWeekProteinAvg(String value) {
    return '모자란 날은 하루 평균 $value 정도였어요.';
  }

  @override
  String clientDietAnalysisWeekGoodAvg(String kcal, String protein) {
    return '하루 평균 $kcal, 단백질 $protein을 드셨어요.';
  }

  @override
  String clientDietAnalysisWeekVsLast(
    int prevLogged,
    int prevDays,
    String way,
  ) {
    String _temp0 = intl.Intl.selectLogic(way, {
      'more': '보다 늘었어요',
      'less': '보다 줄었어요',
      'other': '와 비슷해요',
    });
    return '지난주($prevLogged일 중 $prevDays일)$_temp0.';
  }

  @override
  String clientDietAnalysisAllFew(int days) {
    return '최근 4주 기록이 $days일이라, 7일이 넘으면 흐름을 짚어 드릴게요.';
  }

  @override
  String clientDietAnalysisAllSlotSodium(String slot, int days) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '최근 4주 동안 $_temp0 나트륨이 $days회 목표의 절반을 넘었어요.';
  }

  @override
  String clientDietAnalysisAllCarbHeavy(int pct) {
    return '최근 4주 섭취 칼로리 중 탄수화물이 $pct%로 높은 편이에요.';
  }

  @override
  String clientDietAnalysisAllProteinLight(int pct) {
    return '최근 4주 섭취 칼로리 중 단백질이 $pct%로 낮은 편이에요.';
  }

  @override
  String clientDietAnalysisAllProteinTrendUp(int before, int after) {
    return '단백질 목표를 채운 날이 앞선 2주 $before일에서 최근 2주 $after일로 늘었어요.';
  }

  @override
  String clientDietAnalysisAllProteinTrendDown(int before, int after) {
    return '단백질 목표를 채운 날이 앞선 2주 $before일에서 최근 2주 $after일로 줄었어요.';
  }

  @override
  String clientDietAnalysisAllFrequent(String slot, String food, int count) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '최근 4주 동안 $_temp0 메뉴로 $food $count회가 가장 많았어요.';
  }

  @override
  String clientDietAnalysisAllRepeated(String food1, String food2) {
    return '최근 4주 음식 기록에서 $food1·$food2 비중이 높아요.';
  }

  @override
  String clientDietAnalysisAllGood(int days) {
    return '최근 4주 동안 $days일 기록했고, 흐름이 고른 편이에요.';
  }

  @override
  String clientDietAnalysisFoodsOne(String food1, int count1) {
    return '$food1 $count1회가 대부분이에요.';
  }

  @override
  String clientDietAnalysisFoodsTwo(
    String food1,
    int count1,
    String food2,
    int count2,
  ) {
    return '$food1 $count1회, $food2 $count2회가 대부분이에요.';
  }

  @override
  String clientDietRecQuestion(String slot) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침으로',
      'lunch': '점심으로',
      'dinner': '저녁으로',
      'lateNight': '야식으로',
      'other': '간식으로',
    });
    return '$_temp0 이 메뉴를 회원에게 추천할까요?';
  }

  @override
  String get clientDietRecQuestionNext => '다음 식사로 이 메뉴를 회원에게 추천할까요?';

  @override
  String clientDietRecCounter(int index, int total) {
    return 'AI 추천 $index / $total';
  }

  @override
  String get clientDietRecNo => '아니요';

  @override
  String get clientDietRecPrev => '이전 추천';

  @override
  String get clientDietRecForward => '다음 추천';

  @override
  String get clientDietRecYes => '예, 추천할게요';

  @override
  String clientDietRecExhausted(int count) {
    return 'AI 추천 메뉴 $count개를 모두 넘겼어요.';
  }

  @override
  String get clientDietRecRestart => '처음부터 다시 보기';

  @override
  String get clientDietRecMore => '다른 메뉴 보기';

  @override
  String clientDietRecActive(String date) {
    return '$date에 이 메뉴를 추천했어요. 회원 앱 홈에 트레이너 추천으로 떠 있어요.';
  }

  @override
  String get clientDietRecChange => '바꾸기';

  @override
  String clientDietRecResolved(String name, String date, String slot) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '회원이 $date $_temp0에 추천한 메뉴($name)를 먹었어요.';
  }

  @override
  String clientDietRecResolvedNoSlot(String name, String date) {
    return '회원이 $date에 추천한 메뉴($name)를 먹었어요.';
  }

  @override
  String get clientDietRecNext => '다음 추천 보기';

  @override
  String get clientDietRecConfirmFailed => '추천을 저장하지 못했어요. 다시 시도해 주세요.';

  @override
  String clientDietRecNutrition(String kcal, String protein, String sodium) {
    return '${kcal}kcal · 단백질 ${protein}g · 나트륨 ${sodium}mg';
  }

  @override
  String clientDietRecSlot(String slot) {
    String _temp0 = intl.Intl.selectLogic(slot, {
      'breakfast': '아침',
      'lunch': '점심',
      'dinner': '저녁',
      'lateNight': '야식',
      'other': '간식',
    });
    return '$_temp0';
  }

  @override
  String get authForgotPassword => '비밀번호 찾기';

  @override
  String get authFindEmail => '이메일 찾기';

  @override
  String get findEmailTitle => '이메일 찾기';

  @override
  String get findEmailSubtitle => '가입할 때 입력한 이름과 휴대폰 번호로 가입 이메일을 찾아요.';

  @override
  String get findEmailAction => '이메일 찾기';

  @override
  String get findEmailFoundSubtitle => '입력한 정보로 가입한 계정이에요.';

  @override
  String get findEmailMaskedNote => '개인정보 보호를 위해 이메일 일부를 가렸어요.';

  @override
  String findEmailSocialTitle(String provider) {
    return '$provider 계정으로 가입했어요';
  }

  @override
  String get findEmailSocialBody => '로그인 화면에서 가입한 방법으로 로그인해 주세요.';

  @override
  String get findEmailProviderKakao => '카카오';

  @override
  String get findEmailProviderGoogle => '구글';

  @override
  String get findEmailProviderOther => '소셜';

  @override
  String get findEmailNotFoundTitle => '일치하는 계정을 찾지 못했어요';

  @override
  String get findEmailNotFoundBody =>
      '이름과 휴대폰 번호를 다시 확인해 주세요. 가입할 때 번호를 넣지 않았거나 나중에 바꿨다면 찾을 수 없어요.';

  @override
  String get findEmailRetry => '다시 찾기';

  @override
  String get signUpPhoneHint => '010-0000-0000';

  @override
  String get signUpPhoneHelper => '가입한 이메일을 잊었을 때 찾는 데 쓰는 연락처예요';

  @override
  String get passwordResetTitle => '비밀번호 재설정';

  @override
  String get passwordResetRequestSubtitle => '가입한 이메일로 재설정 코드를 보내 드려요.';

  @override
  String get passwordResetSendAction => '코드 받기';

  @override
  String get passwordResetHaveCode => '이미 코드가 있어요';

  @override
  String get passwordResetSentTitle => '메일을 확인해 주세요';

  @override
  String passwordResetSentBody(String email, int minutes) {
    return '$email 로 가입된 계정이 있다면 $minutes분 동안 한 번 쓸 수 있는 코드를 보냈어요.';
  }

  @override
  String get passwordResetConfirmSubtitle => '메일로 받은 코드와 새 비밀번호를 입력해 주세요.';

  @override
  String get passwordResetCodeHint => '재설정 코드 16자리';

  @override
  String get passwordResetCodeEmpty => '코드를 입력해 주세요';

  @override
  String get passwordResetCodeMalformed => '메일에 적힌 16자리 코드를 입력해 주세요';

  @override
  String get passwordResetCodeInvalid => '코드가 맞지 않거나 만료됐어요. 코드를 다시 받아 주세요.';

  @override
  String get passwordResetConfirmAction => '새 비밀번호 저장';

  @override
  String get passwordResetResend => '코드 다시 받기';

  @override
  String get passwordResetDemoNote => '데모 모드에서는 메일이 가지 않아요. 코드 칸을 미리 채워 두었어요.';

  @override
  String get passwordResetUnavailable =>
      '지금은 재설정 메일을 보낼 수 없어요. 고객 지원으로 문의해 주세요.';

  @override
  String get passwordResetDoneTitle => '비밀번호를 바꿨어요';

  @override
  String get passwordResetDoneBody => '새 비밀번호로 다시 로그인해 주세요. 모든 기기의 로그인이 끝났어요.';

  @override
  String get passwordResetBackToSignIn => '로그인하러 가기';

  @override
  String get passwordResetTooMany => '시도가 너무 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get passwordResetTemporaryFailure => '요청을 처리하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get signUpCodeSend => '인증 코드 받기';

  @override
  String get signUpCodeLabel => '인증 코드';

  @override
  String get signUpCodeSentNotice =>
      '메일로 받은 6자리 코드를 입력해 주세요. 이미 가입된 이메일이면 코드 대신 안내 메일이 가요.';

  @override
  String signUpCodeRemaining(String time) {
    return '남은 시간 $time';
  }

  @override
  String get signUpCodeExpired => '코드가 만료됐어요. 다시 받아 주세요.';

  @override
  String get signUpCodeResend => '다시 받기';

  @override
  String signUpCodeResendIn(int seconds) {
    return '$seconds초 뒤 다시 받기';
  }

  @override
  String signUpCodeDemoNote(String code) {
    return '데모 모드에서는 메일이 가지 않아요. 인증 코드로 $code 를 입력해 주세요.';
  }

  @override
  String get signUpCodeInvalid => '인증 코드가 맞지 않거나 만료됐어요. 코드를 다시 받아 주세요.';

  @override
  String get signUpCodeRequired => '이메일 인증 코드를 입력해 주세요.';

  @override
  String get signUpCodeTooMany => '요청이 너무 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get signUpCodeUnavailable => '지금은 인증 메일을 보낼 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get signUpCodeRequestFailed => '인증 코드를 보내지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get releaseUpdateTitle => '앱이 업데이트됐어요';

  @override
  String get releaseUpdateMessage =>
      '새로고침하면 최신 버전으로 바뀌어요. 작성 중인 내용이 있으면 먼저 저장해 주세요.';

  @override
  String get releaseUpdateReload => '새로고침';

  @override
  String get releaseUpdateDismiss => '안내 닫기';

  @override
  String get errorNetworkUnstable => '연결이 불안정합니다. 네트워크를 확인하고 다시 시도해 주세요.';

  @override
  String get errorServerTemporary => '서버에 일시적인 문제가 있어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get myGymChange => '헬스장 변경';

  @override
  String get myGymInfoEdit => '영업시간·연락처 수정';

  @override
  String get myGymInfoSubtitle =>
      '회원 앱 헬스장 목록과 상세에 그대로 보여요. 같은 헬스장 트레이너 누구나 고칠 수 있고, 마지막에 저장한 내용이 남아요.';

  @override
  String get myGymInfoCardTitle => '회원에게 보이는 헬스장 정보';

  @override
  String get myGymWeekdayHours => '평일 영업시간';

  @override
  String get myGymWeekendHours => '주말 영업시간';

  @override
  String get myGymHoursHint => '예: 06:00 - 23:00';

  @override
  String get myGymPhone => '대표 전화';

  @override
  String get myGymPhoneHint => '예: 02-123-4567';

  @override
  String get myGymTags => '태그';

  @override
  String get myGymAddTag => '태그 추가...';

  @override
  String get myGymTagsEmpty => '아직 태그가 없어요.';

  @override
  String get myGymInfoLoadFailed => '헬스장 정보를 불러오지 못했어요.';

  @override
  String get myGymInfoSaveFailed => '헬스장 정보를 저장하지 못했어요.';

  @override
  String get a11yRemoveGymTag => '태그 삭제';

  @override
  String myGymTagsHint(int max, int length) {
    return '회원 앱 헬스장 카드에 칩으로 보여요. 최대 $max개, 한 개에 $length자까지 적을 수 있어요.';
  }

  @override
  String myGymTagsFull(int max) {
    return '태그는 $max개까지 넣을 수 있어요';
  }

  @override
  String myGymTagTooLong(int length) {
    return '태그는 $length자까지 적을 수 있어요';
  }

  @override
  String myGymHoursWeekday(String hours) {
    return '평일 $hours';
  }

  @override
  String myGymHoursWeekend(String hours) {
    return '주말 $hours';
  }
}
