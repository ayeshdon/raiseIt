part of 'dashboard_screen.dart';

class _TopBar extends StatelessWidget {
  final String tutorName;
  final String profileImageUrl;

  const _TopBar({required this.tutorName, this.profileImageUrl = ''});

  @override
  Widget build(BuildContext context) {
    return _toolbarContent(context);
  }

  Widget _toolbarContent(BuildContext context) {
    return Container(
      color: context.colorScheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.welcome,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: context.customColors.lightText,
                ),
              ),
              Text(
                tutorName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.black,
                ),
              ),
            ],
          ),
          GestureDetector(
            key: GlobalKey(),
            onTap: () => _showMenu(context),
            behavior: HitTestBehavior.opaque,
            child: Avatar(name: tutorName, profileImageUrl: profileImageUrl),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    showMenu<_TopBarMenuAction>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx + size.width,
        offset.dy + size.height,
        offset.dx + size.width + 1,
        0,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: context.colorScheme.surface,
      items: [
        // _buildMenuItem(
        //   context,
        //   value: _TopBarMenuAction.profile,
        //   icon: Icons.person_outline,
        //   label: 'My Profile',
        // ),
        // _buildMenuItem(
        //   context,
        //   value: _TopBarMenuAction.settings,
        //   icon: Icons.settings_outlined,
        //   label: 'Settings',
        // ),
        // _buildMenuItem(
        //   context,
        //   value: _TopBarMenuAction.support,
        //   icon: Icons.help_outline,
        //   label: 'Support',
        // ),
        const PopupMenuDivider(),
        _buildMenuItem(
          context,
          value: _TopBarMenuAction.logout,
          icon: Icons.logout,
          label: context.l10n.logOut,
          isDestructive: true,
        ),
      ],
    ).then((action) async {
      if (action == null) return;
      switch (action) {
        case _TopBarMenuAction.profile:
          break;
        case _TopBarMenuAction.settings:
          break;
        case _TopBarMenuAction.support:
          break;
        case _TopBarMenuAction.logout:
          debugPrint("Logout action selected");
          try {
            await FirebaseAuth.instance.signOut();
            Navigator.of(context).pushNamedAndRemoveUntil(
                OnboardingPage.routeName, (route) => false);
          } catch (e, st) {
            debugPrint('Firebase signOut failed: $e\n$st');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${context.l10n.logOut} failed')),
            );
          }

          break;
      }
    });
  }

  PopupMenuItem<_TopBarMenuAction> _buildMenuItem(
    BuildContext context, {
    required _TopBarMenuAction value,
    required IconData icon,
    required String label,
    bool isDestructive = false,
  }) {
    final color = isDestructive
        ? context.colorScheme.error
        : context.colorScheme.onSurface;

    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 10),
          Text(
            label,
            style: context.textTheme.bodyMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

enum _TopBarMenuAction { profile, settings, support, logout }
