import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'state.dart';
part 'event.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial());

  // Add event handlers here as the home screen evolves.
  // Example:
  // on<HomeFetchDataEvent>(_onFetchData);
}
