class HigherYearRequestDetails {
  final int requestId;
  final DateTime requestDate;
  final String status;
  final StudentInfo student;
  final SimpleItem section;
  final SimpleItem year;
  final SimpleItem semester;
  final List<SimpleItem> selectedSubjects;

  HigherYearRequestDetails({
    required this.requestId,
    required this.requestDate,
    required this.status,
    required this.student,
    required this.section,
    required this.year,
    required this.semester,
    required this.selectedSubjects,
  });

  factory HigherYearRequestDetails.fromJson(Map<String, dynamic> json) {
    return HigherYearRequestDetails(
      requestId: json['requestId'],
      requestDate: DateTime.parse(json['requestDate']),
      status: json['status'],
      student: StudentInfo.fromJson(json['student']),
      section: SimpleItem.fromJson(json['section']),
      year: SimpleItem.fromJson(json['year']),
      semester: SimpleItem.fromJson(json['semester']),
      selectedSubjects: (json['selectedSubjects'] as List)
          .map((e) => SimpleItem.fromJson(e))
          .toList(),
    );
  }
}

// ===== Sub Models =====

class StudentInfo {
  final int studentId;
  final String fullName;
  final String universityNumber;
  final DateTime? birthDate; // 🔥 nullable
  final String fatherName;
  final String motherName;

  StudentInfo({
    required this.studentId,
    required this.fullName,
    required this.universityNumber,
    this.birthDate,
    required this.fatherName,
    required this.motherName,
  });

  factory StudentInfo.fromJson(Map<String, dynamic> json) {
    return StudentInfo(
      studentId: json['studentId'] ?? 0,
      fullName: json['fullName'] ?? '',
      universityNumber: json['universityNumber'] ?? '',
      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,
      fatherName: json['fatherName'] ?? 'غير محدد',
      motherName: json['motherName'] ?? 'غير محدد',
    );
  }
}

class SimpleItem {
  final int id;
  final String name;

  SimpleItem({required this.id, required this.name});

  factory SimpleItem.fromJson(Map<String, dynamic> json) {
    return SimpleItem(id: json['id'], name: json['name']);
  }
}
