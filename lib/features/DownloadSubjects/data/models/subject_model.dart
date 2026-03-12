class SubjectModel {
  final int subjectId;
  final String name;
  final String code;
  final bool? hasPractical;

  SubjectModel({
    required this.subjectId,
    required this.name,
    required this.code,
    this.hasPractical,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      subjectId: json['subjectId'] is int
          ? json['subjectId']
          : int.parse(json['subjectId'].toString()),

      name: json['name']?.toString() ?? '',

      // ✅ code String دائماً
      code: json['code']?.toString() ?? '',

      // ✅ nullable safe
      hasPractical: json['hasPractical'] == null
          ? null
          : json['hasPractical'] as bool,
    );
  }
}
