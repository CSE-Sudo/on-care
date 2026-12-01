import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:oncare_trainer/app/app_icons.dart';
import 'package:oncare_trainer/app/router/routes.dart';
import 'package:oncare_trainer/features/dashboard/domain/activity_feedback.dart';
import 'package:oncare_trainer/gen/l10n/app_localizations.dart';
import 'package:oncare_ui/oncare_ui.dart';

/// "활동 피드백" — 트레이너 활동 피드백 3가지(이행률·이탈 위험 감지, 7일
/// 이상 활동 저조, 식단 피드백 미완료)를 풀어서 보여 주는 카드.
///
/// 이전에는 규칙 기반 코칭 요약(고객별 상태·근거·운동 중심)을 함께 그렸는데,
/// 활동 피드백 하나로 좁혔다 — 두 정보가 한 카드에 있으면 어느 쪽을 먼저
/// 읽어야 할지 애매했다.
///
/// 제목은 "AI 진단"이었지만 실제로는 AI(LLM) 를 부르지 않고 클라이언트에서
/// 규칙(`buildActivityFeedback`/`hasRecentTrainerFeedback`)으로만 계산한다 —
/// 이름이 실제로 하는 일과 달라 "활동 피드백"으로 고쳤다.
class AiSummaryCard extends StatelessWidget {
  /// Creates the card.
  const AiSummaryCard({
    super.key,
    required this.activityFeedback,
    this.hasClients = true,
    this.statusMessage,
  });

  /// 이행률·이탈 위험·식단 피드백 미완료 등 트레이너 활동 피드백 bullets.
  final List<ActivityFeedbackItem> activityFeedback;

  /// 활성 담당 회원이 한 명이라도 있나. 짚을 항목이 없을 때 어느 문장을 쓸지
  /// 가른다 — 회원이 있는데 "아직 담당 회원이 없어요" 라고 말하면 틀린 말이다.
  final bool hasClients;

  /// 피드백을 아직 계산할 수 없을 때(입력 조회 중·실패) 목록 대신 보일 한
  /// 줄. (#2891)
  ///
  /// 빈 목록을 넘기면 "담당 회원이 없어요" 로 읽혀, 못 읽은 것을 없다고
  /// 말하게 된다.
  final String? statusMessage;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    // 대상이 없는 신호는 아예 그리지 않는다 — "0명" 문장은 안내가 아니다.
    final active = statusMessage != null
        ? const <ActivityFeedbackItem>[]
        : activityFeedback.where((i) => i.count > 0).toList();
    // 흰 카드들 사이에서 안내 카드로 구분되도록 옅은 남색 카드형 배너 — 리포트
    // 탭 요약 카드·회원 식단 분석과 같은 모양이다(#2468).
    return AppBanner(
      placement: AppBannerPlacement.card,
      icon: AppIcons.activityFeedback,
      title: l.dashAiSummaryTitle,
      message:
          statusMessage ??
          (active.isEmpty
              ? (hasClients ? l.dashAiAllClear : l.dashAiNoClients)
              : null),
      child: active.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (var i = 0; i < active.length; i++) ...<Widget>[
                  if (i > 0) ...<Widget>[
                    // 기본 구분선(`AppDivider`, lineSubtle)은 옅은 남색 바탕과
                    // 밝기가 거의 같아 보이지 않았다 — 셸 머리·사이드바 경계와
                    // 같은 회색 선(lineStrong)으로 항목을 나눈다(#2202).
                    const SizedBox(height: OnCareSpacing.s16),
                    const AppDivider(color: OnCareColors.lineStrong),
                    const SizedBox(height: OnCareSpacing.s16),
                  ],
                  _ActivityFeedbackDetail(item: active[i]),
                ],
              ],
            ),
    );
  }
}

/// One 트레이너 활동 피드백 bullet, written out in full — headline, a
/// sentence that names the clients naturally, and a right-aligned link to
/// go act on it.
class _ActivityFeedbackDetail extends StatelessWidget {
  const _ActivityFeedbackDetail({required this.item});

  final ActivityFeedbackItem item;

  /// Where each kind's CTA leads — the client most worth checking first.
  String? _destination() {
    if (item.clientIds.isEmpty) return null;
    final id = item.clientIds.first;
    return switch (item.kind) {
      ActivityFeedbackKind.difficultyReview => AppRoutes.coachingFor(id),
      ActivityFeedbackKind.inactiveSevenDays => AppRoutes.messagesFor(id),
      ActivityFeedbackKind.dietFeedbackPending => AppRoutes.clientDetail(
        id,
        section: 'diet',
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final OnCareTokens tokens = context.oncare;
    final destination = _destination();
    // 제목·설명은 왼쪽에서 넓게 숨 쉬고, 버튼은 오른쪽에 붙는다 — 세 항목이
    // 같은 두 칸 그리드로 줄을 맞춰야 나란히 훑어 읽힌다. 버튼은 제목까지 포함한
    // 글 덩어리 전체의 세로 가운데에 선다(#2202) — 설명 두 줄에만 맞추면 제목
    // 쪽이 비어 버튼이 아래로 처져 보였다.
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                item.kind.title(l),
                style: tokens
                    .text(OnCareTypography.label)
                    .copyWith(color: OnCareColors.textPrimary),
              ),
              const SizedBox(height: OnCareSpacing.s4),
              // 추천 행동("프로그램에서 루틴을 조정해보세요")을 설명 문장에
              // 이어 붙인다 — 버튼은 그 탭으로 가는 짧은 링크일 뿐, 무엇을
              // 해야 하는지는 이 문장이 전부 말한다.
              Text(
                '${item.kind.description(l, _names(l, item.clientNames))} '
                '${item.kind.recommendation(l)}',
                style: tokens
                    .text(OnCareTypography.bodySmall)
                    .copyWith(color: OnCareColors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: OnCareSpacing.s8),
        if (destination != null)
          AppButton(
            key: ValueKey<String>('ai-summary-cta-${item.kind.name}'),
            label: item.kind.tabLabel(l),
            onPressed: () => context.go(destination),
            // 기본 채움(메인 색 = 로고 네이비) — 흰 버튼은 옅은 남색 카드 위에서
            // 묻혔다(#2202).
            size: OnCareButtonSize.small,
            trailingIcon: AppIcons.chevronRight,
          ),
      ],
    );
  }

  static String _names(AppLocalizations l, List<String> names) {
    const maxShown = 3;
    if (names.length <= maxShown) return names.join(', ');
    final shown = names.take(maxShown).join(', ');
    return l.dashActivityMoreClients(shown, names.length - maxShown);
  }
}
