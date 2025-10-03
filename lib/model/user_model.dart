class User {
  final String userId;
  final String username;
  final String email;
  final String mobile;
  final String roleId;
  final String role;
  final String isActive;
  final String createdAt;

  User({
    required this.userId,
    required this.username,
    required this.email,
    required this.mobile,
    required this.roleId,
    required this.role,
    required this.isActive,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['user_id'],
      username: json['username'],
      email: json['email'],
      mobile: json['mobile'],
      roleId: json['role_id'],
      role: json['role'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
    );
  }
}
