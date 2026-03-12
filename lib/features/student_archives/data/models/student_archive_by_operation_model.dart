class StudentArchiveByOperationModel {
  final int archiveId;
  final int studentId;
  final String universityNumber;
  final String ministerialNumber;
  final String operationType;
  final DateTime createdAt;
  StudentArchiveByOperationModel({
    required this.archiveId,
    required this.studentId,
    required this.universityNumber,
    required this.ministerialNumber,
    required this.operationType,
    required this.createdAt,
  });

  factory StudentArchiveByOperationModel.fromJson(Map<String, dynamic> json) {
    return StudentArchiveByOperationModel(
      archiveId: json['archiveId'],
      studentId: json['studentId'],
      universityNumber: json['universityNumber'],
      ministerialNumber: json['ministerialNumber'],
      operationType: json['operationType'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
