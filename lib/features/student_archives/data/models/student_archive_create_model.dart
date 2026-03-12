class StudentArchiveCreateModel {
  final int archiveNumber;
  final int studentId;
  final int operationType;
  final DateTime archiveDate;
  final int userId;

  StudentArchiveCreateModel({
    required this.archiveNumber,
    required this.studentId,
    required this.operationType,
    required this.archiveDate,
    required this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      'archiveNumber': archiveNumber,
      'studentId': studentId,
      'operationType': operationType,
      'archiveDate': archiveDate.toIso8601String(),
      'notes': null, // ✅ دائمًا null حسب طلبك
      'userId': userId,
    };
  }
}
