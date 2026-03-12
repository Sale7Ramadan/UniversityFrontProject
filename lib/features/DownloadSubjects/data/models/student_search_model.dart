class StudentSearchModel {
  final int studentId;
  final String universityNumber;
  final String fullName;
  final String? ministerialNumber;
  final DateTime? birthDate;
  final int? cityId;
  final int? sectionId;
  final int? yearId;
  final int status;

  StudentSearchModel({
    required this.studentId,
    required this.universityNumber,
    required this.fullName,
    required this.ministerialNumber,
    this.birthDate,
    this.cityId,
    this.sectionId,
    this.yearId,
    required this.status,
  });

  factory StudentSearchModel.fromJson(Map<String, dynamic> json) {
    return StudentSearchModel(
      studentId: json['studentId'],
      universityNumber: json['universityNumber'],
      fullName: json['fullName'],
      ministerialNumber: json['ministerialNumber'],
      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,
      cityId: json['cityId'],
      sectionId: json['sectionId'],
      yearId: json['yearId'],
      status: json['status'],
    );
  }
}
