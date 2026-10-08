import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:expense_simplified/config/routes/app_pages.dart';
import 'package:expense_simplified/config/routes/app_routes.dart';
import 'package:expense_simplified/core/constants/shared_pref_keys.dart';
import 'package:expense_simplified/core/navigation/route_helper.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';
import 'package:expense_simplified/core/widgets/app_loader.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';
import 'package:expense_simplified/data/repositories/auth_repository_impl.dart';
import 'package:expense_simplified/data/repositories/expense_repository_impl.dart';
import 'package:expense_simplified/domain/repositories/expense_repository.dart';
import 'package:expense_simplified/presentation/auth/bloc/auth_bloc.dart';
import 'package:expense_simplified/presentation/dashboard/bloc/bloc.dart';

/// Root widget of the application.
/// Sets up Bloc providers, theme, route table, and loader overlay.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = SharedPrefs.getBool(SharedPrefKeys.isLoggedIn) ?? false;

    return RepositoryProvider<ExpenseRepository>(
      create: (_) => ExpenseRepositoryImpl(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (_) => AuthBloc(AuthRepositoryImpl()),
          ),
          BlocProvider<DashboardBloc>(
            create: (_) => DashboardBloc(),
          ),
        ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844), // iPhone 14 base
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'Expense Simplified',
            debugShowCheckedModeBanner: false,

            // ── Navigation ─────────────────────────────────────
            navigatorKey: RouteHelper.navigatorKey,
            scaffoldMessengerKey: RouteHelper.scaffoldMessengerKey,
            navigatorObservers: [RouteHelper.dashboardObserver],
            initialRoute: isLoggedIn ? AppRoutes.dashboard : AppRoutes.login,
            routes: appPages,

            // ── Theme ──────────────────────────────────────────
            theme: AppThemes.light,
            darkTheme: AppThemes.dark,
            themeMode: ThemeMode.system,

            // ── Global Loader Overlay ──────────────────────────
            builder: (context, child) => AppLoader(child: child),
          );
        },
        ),
      ),
    );
  }
}
