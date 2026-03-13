import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Core/Theme/app_theme.dart';
import 'features/Auth/cubit/auth_cubit.dart';
import 'features/Auth/cubit/auth_state.dart';
import 'features/Auth/views/login_page.dart';
import 'features/Students/cubit/students_cubit.dart';
import 'features/layout/view/main_layout.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            context.read<StudentsCubit>().loadStudents();
            return const MainLayout();
          }
          return const LoginPage();
        },
      ),
    );
  }
}
