import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/student_archives_cubit.dart';
import '../data/models/operation_type_model.dart';

class OperationTypeDropdown extends StatelessWidget {
  final OperationTypeModel? value;
  final ValueChanged<OperationTypeModel?> onChanged;
  final bool includeAll;

  const OperationTypeDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.includeAll = false,
  });

  /// 👈 object ثابت
  static final OperationTypeModel allType = OperationTypeModel(
    operationTypeId: -1,
    name: 'الكل',
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<StudentArchivesCubit>();

    if (cubit.operationTypes.isEmpty) {
      return const SizedBox();
    }

    final List<OperationTypeModel> types = List.from(cubit.operationTypes);

    if (includeAll) {
      /// ما نضيفه إذا موجود
      if (!types.any((t) => t.operationTypeId == -1)) {
        types.insert(0, allType);
      }
    }

    /// 👇 أهم سطر
    final selectedValue = types.firstWhere(
      (t) => t.operationTypeId == value?.operationTypeId,
      orElse: () => types.first,
    );

    return DropdownButtonFormField<OperationTypeModel>(
      value: value == null ? null : selectedValue,
      decoration: const InputDecoration(
        labelText: 'نوع القيد',
        border: OutlineInputBorder(),
      ),
      items: types
          .map((type) => DropdownMenuItem(value: type, child: Text(type.name)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
