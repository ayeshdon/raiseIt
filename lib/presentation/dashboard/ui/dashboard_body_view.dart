
part of 'dashboard_screen.dart';

class _DashboardBodyView extends StatelessWidget {
  final DashboardSuccess state;

  const _DashboardBodyView({required this.state});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: RefreshIndicator(
        color: context.colorScheme.primary,
        onRefresh: () async =>
            context.read<DashboardBloc>().add(const DashboardRefreshed()),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (state.activeSession != null)
              _ActiveSessionCard(session: state.activeSession!),
            const SizedBox(height: 10),
            if (state.hasUsedFreeSession) const _FreeSessionBanner(),
            const SizedBox(height: 10),
            NewSessionButton(isDisabled: state.activeSession != null),
            const SizedBox(height: 6),
            const AppLabel(label: 'Past sessions'),
            ...state.pastSessions.map(
                  (s) => DetailsListItem(title: s.title, description: 'Apr 28 - 12 chits',)
            ),
          ],
        ),
      ),
    );
  }
}