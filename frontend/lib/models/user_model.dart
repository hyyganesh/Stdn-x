/// Authenticated user model matching FastAPI UserResponse.
class UserModel {
  const UserModel({
    required this.id,
    required this.email,
    required this.collegeId,
    required this.fullName,
    required this.role,
    this.phone,
    this.isActive = true,
    this.isApproved = true,
  });

  final String id;
  final String email;
  final String collegeId;
  final String fullName;
  final String role; // 'student' | 'faculty' | 'admin'
  final String? phone;
  final bool isActive;
  final bool isApproved;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      collegeId: json['college_id'] as String,
      fullName: json['full_name'] as String,
      role: json['role'] as String,
      phone: json['phone'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      isApproved: json['is_approved'] as bool? ?? true,
    );
  }
}
