// main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/snackbar/presenter/bloc/snackbar_bloc.dart';
import 'features/snackbar/presenter/bloc/snackbar_state.dart';
import 'features/snackbar/presenter/widgets/snackbar_widget.dart';
import 'injection_container.dart';

void main() async {
  // ✅ Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // ✅ Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ✅ Initialize dependency injection (includes Supabase)
  await init();

  // ✅ Run app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // ===== APP CONFIG =====
      title: 'Awarely',
      debugShowCheckedModeBanner: false,

      // ===== THEME =====
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // ===== SCAFFOLD MESSENGER =====
      scaffoldMessengerKey: sl<GlobalKey<ScaffoldMessengerState>>(),

      // ===== ROUTING =====
      routerConfig: AppRouter.router,

      // ===== GLOBAL BLOC PROVIDERS =====
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            // ✅ Snackbar BLoC (global)
            BlocProvider(
              create: (_) => sl<SnackbarBloc>(),
            ),

            // ✅ Add more global BLoCs here if needed
            // Example: Theme BLoC, Connectivity BLoC, etc.
            // BlocProvider(
            //   create: (_) => sl<ThemeBloc>(),
            // ),
          ],
          child: BlocListener<SnackbarBloc, SnackbarState>(
            listener: (context, state) {
              final messengerKey = sl<GlobalKey<ScaffoldMessengerState>>();

              if (state is SnackbarVisible) {
                messengerKey.currentState?.showSnackBar(
                  AppSnackbar.build(state.data),
                );
              } else if (state is SnackbarHidden) {
                messengerKey.currentState?.hideCurrentSnackBar();
              }
            },
            child: child!,
          ),
        );
      },
    );
  }
}