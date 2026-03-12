class SemesterModel {
  final int id;
  final String name;
  final int order;

  SemesterModel({required this.id, required this.name, required this.order});

  factory SemesterModel.fromJson(Map<String, dynamic> json) {
    return SemesterModel(
      id: json['semesterId'], // 🔥 المهم
      name: json['name'],
      order: json['order'],
    );
  }
}
