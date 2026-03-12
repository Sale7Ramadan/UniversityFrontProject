import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:univsystem/features/Master-data/cities/cubit/cities_cubit.dart';
import 'package:univsystem/features/Master-data/cities/data/service/cities_api_service.dart';
import 'package:univsystem/features/Master-data/sections/cubit/sections_cubit.dart';
import 'package:univsystem/features/Master-data/sections/data/service/sections_api_service.dart';
import 'package:univsystem/features/Master-data/years/cubit/years_cubit.dart';
import 'package:univsystem/features/Master-data/years/data/service/years_api_service.dart';

import 'Core/Network/dio_client.dart';
import 'Core/Theme/app_theme.dart';

// ===== Auth =====
import 'features/Auth/cubit/auth_cubit.dart';
import 'features/Auth/cubit/auth_state.dart';
import 'features/Auth/data/services/auth_api_service.dart';
import 'features/Auth/views/login_page.dart';

// ===== Layout =====
import 'features/layout/view/main_layout.dart';

// ===== Students =====
import 'features/Students/cubit/students_cubit.dart';
import 'features/Students/data/repositories/students_repository.dart';
import 'features/Students/data/services/students_api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = DioClient.create();

    return MultiBlocProvider(
      providers: [
        // ===== Auth =====
        BlocProvider(create: (_) => AuthCubit(AuthApiService(dio))),

        // ===== Students =====
        BlocProvider(
          create: (_) =>
              StudentsCubit(StudentsRepository(StudentsApiService(dio))),
        ),

        // ===== Master Data Cubits =====
        BlocProvider(create: (_) => CitiesCubit(CitiesApiService(dio))),
        BlocProvider(create: (_) => SectionsCubit(SectionsApiService(dio))),
        BlocProvider(create: (_) => YearsCubit(YearsApiService(dio))),
      ],
      child: MultiProvider(
        providers: [
          Provider(create: (_) => SectionsApiService(dio)),
          Provider(create: (_) => YearsApiService(dio)),
          Provider(create: (_) => StudentsApiService(dio)),
        ],
        child: MaterialApp(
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
        ),
      ),
    );
  }
}
