class StudentModel {
  final int studentId;
  final String universityNumber;
  final String firstName;
  final String lastName;
  final String fatherName;
  final String motherName;
  final String? ministerialNumber;
  final DateTime? birthDate;
  final int? cityId;
  final int? sectionId;
  final int? yearId;
  final int status;

  StudentModel({
    required this.studentId,
    required this.universityNumber,
    required this.firstName,
    required this.lastName,
    required this.fatherName,
    required this.motherName,
    required this.ministerialNumber,
    this.birthDate,
    this.cityId,
    this.sectionId,
    this.yearId,
    required this.status,
  });

  String get fullName => "$firstName $lastName";

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    final fullName = json['fullName'];

    String firstName = '';
    String lastName = '';

    if (fullName != null && fullName.toString().contains(' ')) {
      firstName = fullName.split(' ').first;
      lastName = fullName.split(' ').sublist(1).join(' ');
    } else if (fullName != null) {
      firstName = fullName;
    }

    return StudentModel(
      studentId: json['studentId'] ?? 0,
      universityNumber: json['universityNumber'] ?? '',

      firstName: json['firstName'] ?? firstName,
      lastName: json['lastName'] ?? lastName,

      fatherName: json['fatherName'] ?? 'غير محدد',
      motherName: json['motherName'] ?? 'غير محدد',

      ministerialNumber: json['ministerialNumber'],

      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'])
          : null,

      cityId: json['cityId'],
      sectionId: json['sectionId'],
      yearId: json['yearId'],

      status: json['status'] ?? 0,
    );
  }
}
