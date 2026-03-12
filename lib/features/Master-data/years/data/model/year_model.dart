class YearModel {
  final int id;
  final String name;

  YearModel({required this.id, required this.name});

  factory YearModel.fromJson(Map<String, dynamic> json) {
    return YearModel(id: json['yearId'], name: json['name']);
  }
}
