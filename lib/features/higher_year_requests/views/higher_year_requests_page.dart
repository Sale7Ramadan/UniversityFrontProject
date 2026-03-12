import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/higher_year_requests/views/higher_year_request_details_page.dart';

import '../cubit/higher_year_requests_cubit.dart';
import '../cubit/higher_year_requests_state.dart';
import '../data/services/higher_year_requests_api_service.dart';
import '../data/models/higher_year_request_list_item.dart';

class HigherYearRequestsPage extends StatelessWidget {
  const HigherYearRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HigherYearRequestsCubit(
        HigherYearRequestsApiService(DioClient.create()),
      )..loadRequests(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('سجل طلبات تنزيل المواد'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                context.read<HigherYearRequestsCubit>().loadRequests();
              },
            ),
          ],
        ),
        body: BlocBuilder<HigherYearRequestsCubit, HigherYearRequestsState>(
          builder: (context, state) {
            if (state is HigherYearRequestsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HigherYearRequestsError) {
              return Center(child: Text(state.message));
            }

            if (state is HigherYearRequestsLoaded) {
              final requests = state.requests.cast<HigherYearRequestListItem>();

              if (requests.isEmpty) {
                return const Center(child: Text('لا يوجد طلبات'));
              }

              return Container(
                decoration: const BoxDecoration(color: Color(0xfff4f6f9)),
                padding: const EdgeInsets.all(24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildHeader(),
                      const Divider(height: 1),
                      Expanded(
                        child: ListView.builder(
                          itemCount: requests.length,
                          itemBuilder: (context, index) {
                            final r = requests[index];

                            return _RequestRow(index: index, request: r);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}

/// 🔹 Header
Widget _buildHeader() {
  return Container(
    height: 60,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    decoration: const BoxDecoration(
      color: Color(0xff1e293b),
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _HeaderItem("تاريخ الطلب"),
        _HeaderItem("الحالة"),
        _HeaderItem("السنة"),
        _HeaderItem("القسم"),
        _HeaderItem("الرقم الجامعي"),
        _HeaderItem("اسم الطالب"),
        _HeaderItem("رقم الطلب"),
      ],
    ),
  );
}

class _HeaderItem extends StatelessWidget {
  final String text;
  const _HeaderItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    );
  }
}

/// 🔹 Row
class _RequestRow extends StatefulWidget {
  final int index;
  final HigherYearRequestListItem request;

  const _RequestRow({required this.index, required this.request});

  @override
  State<_RequestRow> createState() => _RequestRowState();
}

class _RequestRowState extends State<_RequestRow> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final isEven = widget.index.isEven;
    final cubit = context.read<HigherYearRequestsCubit>();

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: isHover
              ? const Color(0xffe2e8f0)
              : isEven
              ? Colors.white
              : const Color(0xfff8fafc),
          border: const Border(bottom: BorderSide(color: Color(0xffe5e7eb))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(r.requestDate.toLocal().toString().split(' ').first),

            _StatusChip(status: r.status),

            /// السنة (فلترة)
            GestureDetector(
              onTap: () => cubit.filterRequests(yearId: r.yearId),
              child: _clickableText(r.year),
            ),

            /// القسم (فلترة)
            GestureDetector(
              onTap: () => cubit.filterRequests(sectionId: r.sectionId),
              child: _clickableText(r.section),
            ),

            /// الرقم الجامعي (فلترة)
            GestureDetector(
              onTap: () =>
                  cubit.filterRequests(universityNumber: r.universityNumber),
              child: _clickableText(r.universityNumber),
            ),

            /// اسم الطالب (فلترة)
            GestureDetector(
              onTap: () => cubit.filterRequests(studentName: r.studentName),
              child: _clickableText(r.studentName),
            ),

            Text(r.requestId.toString()),
          ],
        ),
      ),
    );
  }
}

Widget _clickableText(String text) {
  return Text(
    text,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      color: Colors.blue,
      decoration: TextDecoration.underline,
    ),
  );
}

/// 🔹 Status Chip
class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final isPending = status == 'PENDING';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isPending
            ? Colors.orange.withOpacity(.15)
            : Colors.green.withOpacity(.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isPending ? Colors.orange : Colors.green,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
