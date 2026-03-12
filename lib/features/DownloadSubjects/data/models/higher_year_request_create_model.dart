class HigherYearRequestCreateModel {
  final int studentId;
  final int yearId;
  final int sectionId;
  final int semesterId;
  final List<int> selectedSubjectIds;

  HigherYearRequestCreateModel({
    required this.studentId,
    required this.yearId,
    required this.sectionId,
    required this.semesterId,
    required this.selectedSubjectIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'yearId': yearId,
      'sectionId': sectionId,
      'semesterId': semesterId,
      'selectedSubjectIds': selectedSubjectIds,
    };
  }
}
