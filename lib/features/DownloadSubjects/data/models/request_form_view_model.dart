class RequestFormViewModel {
  final String fullName;
  final String universityNumber;
  final DateTime? birthDate;
  final String fatherName;
  final String motherName;

  final String sectionName;
  final String yearName;
  final String semesterName;

  final List<String> selectedSubjects;

  RequestFormViewModel({
    required this.fullName,
    required this.universityNumber,
    this.birthDate,
    required this.fatherName,
    required this.motherName,
    required this.sectionName,
    required this.yearName,
    required this.semesterName,
    required this.selectedSubjects,
  });
}
