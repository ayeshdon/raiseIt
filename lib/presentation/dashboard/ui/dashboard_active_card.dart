part of 'dashboard_screen.dart';

class _ActiveSessionCard extends StatelessWidget {
  final SessionEntity session;

  const _ActiveSessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        border: Border.all(color: context.colorScheme.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.activeSessionCap,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: context.customColors.lightText,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 8),
          LiveBadge(
            backgroundColor: context.customColors.liveBadgeBackground,
            dotColor: context.customColors.liveBadgeDot,
            textColor: context.customColors.liveBadgeText,
            label: context.l10n.liveNow,
          ),
          const SizedBox(height: 8),
          Text(
            session.title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: context.customColors.black,
            ),
          ),
          const SizedBox(height: 2),
          // Text(
          //   '${session.studentCount} students · ${session.chitCount} chits',
          //   style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
          // ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: context.l10n.openSession,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlineButton(
                  label: context.l10n.shareCode,
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
