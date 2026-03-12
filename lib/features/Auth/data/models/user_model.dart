class UserModel {
  final int userId;
  final String username;
  final String role;

  UserModel({required this.userId, required this.username, required this.role});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'],
      username: json['username'],
      role: json['role'],
    );
  }
}
