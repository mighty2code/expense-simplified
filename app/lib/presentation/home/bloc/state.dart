part of 'bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

// Add states below as features are built:
// class HomeLoading extends HomeState { ... }
// class HomeLoaded extends HomeState { ... }
// class HomeError extends HomeState { ... }
