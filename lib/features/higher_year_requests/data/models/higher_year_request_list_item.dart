class HigherYearRequestListItem {
  final int requestId;
  final String studentName;
  final String universityNumber;

  final int sectionId;
  final String section;

  final int yearId;
  final String year;

  final String status;
  final DateTime requestDate;

  HigherYearRequestListItem({
    required this.requestId,
    required this.studentName,
    required this.universityNumber,
    required this.sectionId,
    required this.section,
    required this.yearId,
    required this.year,
    required this.status,
    required this.requestDate,
  });

  factory HigherYearRequestListItem.fromJson(Map<String, dynamic> json) {
    return HigherYearRequestListItem(
      requestId: json['requestId'],
      studentName: json['studentName'],
      universityNumber: json['universityNumber'],
      sectionId: json['sectionId'], // 👈 مهم
      section: json['section'],
      yearId: json['yearId'], // 👈 مهم
      year: json['year'],
      status: json['status'],
      requestDate: DateTime.parse(json['requestDate']),
    );
  }
}
