import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';
import 'package:expense_simplified/core/widgets/custom_app_bar.dart';
import 'package:expense_simplified/presentation/home/bloc/bloc.dart';

/// Home screen — currently empty, ready for development.
/// Connected to [HomeBloc] for future data loading.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      appBar: CustomAppBar(title: 'Home', showBack: false),
      body: SizedBox.expand(),
      // ↑ Empty for now — add widgets as features are built
    );
  }
}

