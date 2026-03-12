class CreateStudentModel {
  final String universityNumber;
  final String firstName;
  final String lastName;
  final String ministerialNumber;
  final String fatherName;
  final String motherName;
  final DateTime birthDate;
  final int cityId;
  final int sectionId;
  final int yearId;

  CreateStudentModel({
    required this.universityNumber,
    required this.firstName,
    required this.lastName,
    required this.ministerialNumber,
    required this.fatherName,
    required this.motherName,
    required this.birthDate,
    required this.cityId,
    required this.sectionId,
    required this.yearId,
  });

  Map<String, dynamic> toJson() {
    return {
      "universityNumber": universityNumber,
      "firstName": firstName,
      "lastName": lastName,
      "ministerialNumber": ministerialNumber,
      "fatherName": fatherName,
      "motherName": motherName,
      "birthDate": birthDate.toIso8601String(),
      "cityId": cityId,
      "sectionId": sectionId,
      "yearId": yearId,
    };
  }
}
