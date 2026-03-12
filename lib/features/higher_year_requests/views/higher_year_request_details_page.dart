import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';

import '../cubit/higher_year_requests_cubit.dart';
import '../cubit/higher_year_requests_state.dart';
import '../data/services/higher_year_requests_api_service.dart';
import '../../DownloadSubjects/widgets/step-request-form.dart';
import '../../DownloadSubjects/data/models/request_form_view_model.dart';

class HigherYearRequestDetailsPage extends StatelessWidget {
  final int requestId;

  const HigherYearRequestDetailsPage({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HigherYearRequestsCubit(
        HigherYearRequestsApiService(DioClient.create()),
      )..loadRequestDetails(requestId),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تفاصيل طلب تنزيل مواد'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'العودة إلى السجل',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),

        body: BlocBuilder<HigherYearRequestsCubit, HigherYearRequestsState>(
          builder: (context, state) {
            if (state is HigherYearRequestsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HigherYearRequestsError) {
              return Center(child: Text(state.message));
            }

            if (state is HigherYearRequestDetailsLoaded) {
              final request = state.request;

              // 🔁 تحويل الـ API response إلى ViewModel للفورم
              final formData = RequestFormViewModel(
                fullName: request.student.fullName,
                universityNumber: request.student.universityNumber,
                birthDate: request.student.birthDate,
                fatherName: request.student.fatherName,
                motherName: request.student.motherName,
                sectionName: request.section.name,
                yearName: request.year.name,
                semesterName: request.semester.name,
                selectedSubjects: List<String>.from(
                  request.selectedSubjects.map((e) => e.name),
                ),
              );

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: StepRequestForm(
                  data: formData,
                  readOnly: true, // 🔒 عرض فقط
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
