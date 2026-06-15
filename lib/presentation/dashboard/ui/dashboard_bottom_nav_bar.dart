part of 'dashboard_screen.dart';

class _TutorBottomNavBar extends StatelessWidget {
  const _TutorBottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF0EEFF))),
      ),
      child: Row(
        children: [
          _NavItem(
              icon: Icons.home_filled,
              label: context.l10n.home,
              isActive: true,
              onTap: () {}),
          _NavItem(
              icon: Icons.add_circle_outline,
              label: context.l10n.newTxt,
              isActive: false,
              onTap: () {}),
          _NavItem(
              icon: Icons.article_outlined,
              label: context.l10n.history,
              isActive: false,
              onTap: () {}),
          _NavItem(
              icon: Icons.person_outline,
              label: context.l10n.profile,
              isActive: false,
              onTap: () {}),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        isActive ? context.colorScheme.primary : context.customColors.lightText;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
