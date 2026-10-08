part of 'bloc.dart';

class DashboardState extends Equatable {
  final int selectedIndex;

  const DashboardState({required this.selectedIndex});

  DashboardState copyWith({int? selectedIndex}) {
    return DashboardState(selectedIndex: selectedIndex ?? this.selectedIndex);
  }

  @override
  List<Object?> get props => [selectedIndex];
}
