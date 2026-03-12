// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/archive_records/data/services/archive_records_api-service.dart';
import '../cubit/archive_records_details_cubit.dart';
import '../cubit/archive_records_details_state.dart';

class ArchiveRecordsDetailsPage extends StatelessWidget {
  final int operationTypeId;
  final String operationName;

  const ArchiveRecordsDetailsPage({
    super.key,
    required this.operationTypeId,
    required this.operationName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArchiveRecordsDetailsCubit(
        StudentArchivesApiiService(DioClient.create()),
      )..loadFirstPage(operationTypeId),
      child: _ArchiveRecordsView(operationName: operationName),
    );
  }
}

class _ArchiveRecordsView extends StatelessWidget {
  final String operationName;

  const _ArchiveRecordsView({required this.operationName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(operationName),
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<ArchiveRecordsDetailsCubit, ArchiveRecordsDetailsState>(
        builder: (context, state) {
          final cubit = context.read<ArchiveRecordsDetailsCubit>();

          if (state is ArchiveRecordsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ArchiveRecordsError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is ArchiveRecordsLoaded) {
            final records = state.records;
            return Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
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
                      /// Header
                      Container(
                        height: 60,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: const BoxDecoration(
                          color: Color(0xff1e293b),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _HeaderItem("التاريخ"),
                            _HeaderItem("نوع القيد"),
                            _HeaderItem("السنة"),
                            _HeaderItem("القسم"),
                            _HeaderItem("الطالب"),
                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      /// List of Records
                      Expanded(
                        child: ListView.builder(
                          itemCount: records.length,
                          itemBuilder: (context, index) {
                            final r = records[index];
                            return _RecordRow(
                              index: index,
                              studentName: r.studentName,
                              sectionName: r.sectionName,
                              yearName: r.yearName,
                              operationType: r.operationType,
                              createdAt: r.createdAt,
                            );
                          },
                        ),
                      ),

                      /// Pagination
                      const SizedBox(height: 16),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(state.totalPages, (index) {
                          final page = index + 1;
                          final isSelected = page == state.currentPage;
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: isSelected ? 4 : 0,
                              backgroundColor: isSelected
                                  ? Colors.blue
                                  : Colors.grey.shade200,
                              foregroundColor: isSelected
                                  ? Colors.white
                                  : Colors.black87,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => cubit.loadPage(page),
                            child: Text(
                              '$page',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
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
        letterSpacing: 0.5,
      ),
    );
  }
}

class _RecordRow extends StatefulWidget {
  final int index;
  final String studentName;
  final String sectionName;
  final String yearName;
  final String operationType;
  final DateTime createdAt;

  const _RecordRow({
    required this.index,
    required this.studentName,
    required this.sectionName,
    required this.yearName,
    required this.operationType,
    required this.createdAt,
  });
  @override
  State<_RecordRow> createState() => _RecordRowState();
}

class _RecordRowState extends State<_RecordRow> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final isEven = widget.index.isEven;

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
            Text(
              "${widget.createdAt.year}-${widget.createdAt.month}-${widget.createdAt.day}",
            ),
            Text(widget.operationType),
            Text(widget.yearName),
            Text(widget.sectionName),
            Text(widget.studentName),
          ],
        ),
      ),
    );
  }
}
