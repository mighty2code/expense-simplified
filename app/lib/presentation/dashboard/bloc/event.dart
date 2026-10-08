part of 'bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Fired when the user taps a bottom navigation tab.
class DashboardTabChanged extends DashboardEvent {
  final int tabIndex;
  const DashboardTabChanged(this.tabIndex);

  @override
  List<Object?> get props => [tabIndex];
}
