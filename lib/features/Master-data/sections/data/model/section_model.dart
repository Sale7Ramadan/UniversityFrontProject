class SectionModel {
  final int sectionId;
  final String name;
  final bool active;

  SectionModel({
    required this.sectionId,
    required this.name,
    required this.active,
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      sectionId: json['sectionId'] as int,
      name: json['name'] as String,
      active: json['active'] as bool,
    );
  }
}
