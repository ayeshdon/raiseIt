part of 'dashboard_screen.dart';

class _SuccessView extends StatelessWidget {
  const _SuccessView();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<UserBloc, UserState>(builder: (context, state) {
          String displayName = 'User';
          String photoUrl = '';

          if (state is UserLoaded) {
            displayName = state.user.displayName ?? 'User';
            photoUrl = state.user.photoUrl ?? '';
          }
          return _TopBar(tutorName: displayName, profileImageUrl: photoUrl);
        }),
        BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            if (state is DashboardLoading) {
              return Center(
                  child: LoadingView(
                message: context.l10n.fetchingDashboard,
              ));
            }
            if (state is DashboardFailure) {
              return ErrorView(
                  message: state.message,
                  onTap: () {
                    context
                        .read<DashboardBloc>()
                        .add(const DashboardRefreshed());
                  });
            }
            if (state is DashboardSuccess) {
              return _DashboardBodyView(state: state);
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
