class OperationTypeModel {
  final int operationTypeId;
  final String name;

  OperationTypeModel({required this.operationTypeId, required this.name});

  factory OperationTypeModel.fromJson(Map<String, dynamic> json) {
    return OperationTypeModel(
      operationTypeId: json['operationTypeId'] as int,
      name: json['name'] as String,
    );
  }
}
