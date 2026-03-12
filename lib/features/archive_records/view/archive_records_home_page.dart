// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import '../../student_archives/data/services/student_archives_api_service.dart';
import '../cubit/archive_records_cubit.dart';
import '../cubit/archive_records_state.dart';
import 'archive_records_details_page.dart';

class ArchiveRecordsHomePage extends StatelessWidget {
  const ArchiveRecordsHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ArchiveRecordsCubit(StudentArchivesApiService(DioClient.create()))
            ..loadOperationTypes(),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سجلات الأرشيف")),
      body: BlocBuilder<ArchiveRecordsCubit, ArchiveRecordsState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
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
                      child: state is ArchiveRecordsLoaded
                          ? Column(
                              children: [
                                _buildHeader(),
                                const Divider(height: 1),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: state.operationTypes.length,
                                    itemBuilder: (context, index) {
                                      final type = state.operationTypes[index];

                                      return _ArchiveTypeRow(
                                        index: index,
                                        name: type.name,
                                        operationTypeId: type.operationTypeId,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            )
                          : const Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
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
        _HeaderItem("عرض"),
        _HeaderItem("عدد السجلات"),
        _HeaderItem("نوع القيد"),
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
class _ArchiveTypeRow extends StatefulWidget {
  final int index;
  final String name;
  final int operationTypeId;

  const _ArchiveTypeRow({
    required this.index,
    required this.name,
    required this.operationTypeId,
  });

  @override
  State<_ArchiveTypeRow> createState() => _ArchiveTypeRowState();
}

class _ArchiveTypeRowState extends State<_ArchiveTypeRow> {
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
              ? const Color(0xfff1f5f9)
              : isEven
              ? Colors.white
              : const Color(0xfff8fafc),
          border: const Border(bottom: BorderSide(color: Color(0xffe5e7eb))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1e293b),
                foregroundColor: Colors.white, // 👈 كلمة عرض بالأبيض
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ArchiveRecordsDetailsPage(
                      operationTypeId: widget.operationTypeId,
                      operationName: widget.name,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.open_in_new, size: 16),
              label: const Text(
                "عرض",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Text("-"),
            Text(
              widget.name,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
