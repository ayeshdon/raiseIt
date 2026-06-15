abstract class DashboardEvent {
  const DashboardEvent();
}

class DashboardLoaded extends DashboardEvent {
  const DashboardLoaded();
}

class DashboardRefreshed extends DashboardEvent {
  const DashboardRefreshed();
}
