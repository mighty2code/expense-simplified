import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'state.dart';
part 'event.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState(selectedIndex: 0)) {
    on<DashboardTabChanged>(_onTabChanged);
  }

  void _onTabChanged(DashboardTabChanged event, Emitter<DashboardState> emit) {
    emit(state.copyWith(selectedIndex: event.tabIndex));
  }
}
