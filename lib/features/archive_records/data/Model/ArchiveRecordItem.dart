class ArchiveRecordItem {
  final int archiveId;
  final int studentId;
  final String universityNumber;
  final String ministerialNumber;
  final String operationType;
  final DateTime createdAt;
  final int totalCount;
  final int totalPages;

  // هاي جاية من المابينغ
  final String studentName;
  final String sectionName;
  final String yearName;

  ArchiveRecordItem({
    required this.archiveId,
    required this.studentId,
    required this.universityNumber,
    required this.ministerialNumber,
    required this.operationType,
    required this.createdAt,
    required this.totalCount,
    required this.totalPages,
    required this.studentName,
    required this.sectionName,
    required this.yearName,
  });

  factory ArchiveRecordItem.fromJson(Map<String, dynamic> json) {
    return ArchiveRecordItem(
      archiveId: json['archiveId'] ?? 0,
      studentId: json['studentId'] ?? 0,
      universityNumber: json['universityNumber']?.toString() ?? '',
      ministerialNumber: json['ministerialNumber']?.toString() ?? '',
      operationType: json['operationType'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      totalCount: json['totalCount'] ?? 0,
      totalPages: json['totalPages'] ?? 1,

      // نحط قيم مؤقتة
      studentName: '',
      sectionName: '',
      yearName: '',
    );
  }
}
