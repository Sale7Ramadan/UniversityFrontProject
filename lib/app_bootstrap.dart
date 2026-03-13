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
import 'app.dart';
import 'features/Auth/cubit/auth_cubit.dart';
import 'features/Auth/data/services/auth_api_service.dart';
import 'features/Students/cubit/students_cubit.dart';
import 'features/Students/data/repositories/students_repository.dart';
import 'features/Students/data/services/students_api_service.dart';

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = DioClient.create();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthApiService(dio))),
        BlocProvider(
          create: (_) =>
              StudentsCubit(StudentsRepository(StudentsApiService(dio))),
        ),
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
        child: const App(),
      ),
    );
  }
}
