import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raiseit/presentation/dashboard/dashboard_event.dart';
import 'package:raiseit/presentation/dashboard/dashboard_state.dart';
import 'package:raiseit/presentation/dashboard/usecase/get_dashboard_data_use_case.dart';

class DashboardBloc
    extends Bloc<DashboardEvent, DashboardState> {
  final GetDashboardDataUseCase getDashboardUseCase;

  DashboardBloc({ required this.getDashboardUseCase})
      : super(const DashboardInitial()) {
    on<DashboardLoaded>(_onLoaded);
    on<DashboardRefreshed>(_onLoaded);
  }

  Future<void> _onLoaded(
      DashboardEvent event,
      Emitter<DashboardState> emit,
      ) async {
    emit(const DashboardLoading());
    try {
      final data = await getDashboardUseCase();
      emit(DashboardSuccess(
        activeSession: data.activeSession,
        pastSessions: data.pastSessions,
        hasUsedFreeSession: data.hasUsedFreeSession,
      ));
    } catch (e) {
      emit(DashboardFailure(message: e.toString()));
    }
  }
}
