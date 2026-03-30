class UserEntity {
  final String? userId;
  final String username;
  final String email;
  final String? gender;
  final String? dob;
  final String? profileImage;
  final Map<String, dynamic>? socialLinks;
  final bool? isVerified;

  UserEntity({
    this.userId,
    required this.username,
    required this.email,
    this.gender,
    this.dob,
    this.profileImage,
    this.socialLinks,
    this.isVerified,
  });
}
