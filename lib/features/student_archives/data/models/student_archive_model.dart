class StudentArchiveModel {
  final int studentArchiveId;
  final int archiveNumber;
  final int studentId;
  final int operationType;
  final DateTime archiveDate;
  final String? notes;
  final int userId;

  StudentArchiveModel({
    required this.studentArchiveId,
    required this.archiveNumber,
    required this.studentId,
    required this.operationType,
    required this.archiveDate,
    this.notes,
    required this.userId,
  });

  factory StudentArchiveModel.fromJson(Map<String, dynamic> json) {
    return StudentArchiveModel(
      studentArchiveId: json['studentArchiveId'],
      archiveNumber: json['archiveNumber'],
      studentId: json['studentId'],
      operationType: json['operationType'],
      archiveDate: DateTime.parse(json['archiveDate']),
      notes: json['notes'],
      userId: json['userId'],
    );
  }
}
