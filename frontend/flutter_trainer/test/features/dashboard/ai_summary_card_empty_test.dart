import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:oncare_trainer/app/app_theme.dart';
import 'package:oncare_trainer/features/dashboard/domain/activity_feedback.dart';
import 'package:oncare_trainer/features/dashboard/presentation/widgets/ai_summary_card.dart';
import 'package:oncare_trainer/gen/l10n/app_localizations.dart';
import 'package:oncare_trainer/gen/l10n/app_localizations_ko.dart';
import 'package:oncare_ui/oncare_ui.dart' show keepWords;

/// 기대 문구는 로케일을 명시해 읽는다. 카드 배너는 단어 단위로 줄을 바꾸므로
/// [keepWords] 를 거친 글자와 맞춘다.
final AppLocalizationsKo _ko = AppLocalizationsKo();

Future<void> _pump(WidgetTester tester, Widget card) => tester.pumpWidget(
  MaterialApp(
    theme: AppTheme.light(),
    locale: const Locale('ko'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: SingleChildScrollView(child: card)),
  ),
);

/// 대상이 0명인 신호만 있는 목록 — 화면에 그릴 항목이 없다.
const List<ActivityFeedbackItem> _allZero = <ActivityFeedbackItem>[
  ActivityFeedbackItem(
    kind: ActivityFeedbackKind.difficultyReview,
    clientNames: <String>[],
    clientIds: <String>[],
  ),
];

void main() {
  // 담당 회원이 있는데 짚을 항목이 없을 때 "아직 담당 회원이 없어요" 라고
  // 말했다 — 회원이 있는 계정에서 틀린 말이다.
  testWidgets('회원은 있는데 짚을 항목이 없으면 순조롭다고 말한다', (tester) async {
    await _pump(tester, const AiSummaryCard(activityFeedback: _allZero));

    expect(find.text(keepWords(_ko.dashAiAllClear)), findsOneWidget);
    expect(find.text(keepWords(_ko.dashAiNoClients)), findsNothing);
  });

  testWidgets('활성 담당 회원이 없으면 회원 등록 안내를 그대로 보인다', (tester) async {
    await _pump(
      tester,
      const AiSummaryCard(activityFeedback: _allZero, hasClients: false),
    );

    expect(find.text(keepWords(_ko.dashAiNoClients)), findsOneWidget);
    expect(find.text(keepWords(_ko.dashAiAllClear)), findsNothing);
  });

  testWidgets('조회 중 안내는 회원 유무 문장보다 앞선다', (tester) async {
    await _pump(
      tester,
      AiSummaryCard(
        activityFeedback: _allZero,
        statusMessage: _ko.dashActivityFeedbackLoading,
      ),
    );

    expect(
      find.text(keepWords(_ko.dashActivityFeedbackLoading)),
      findsOneWidget,
    );
    expect(find.text(keepWords(_ko.dashAiAllClear)), findsNothing);
  });
}
