import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    super.userId,
    required super.username,
    required super.email,
    super.gender,
    super.dob,
    super.profileImage,
    super.socialLinks,
    super.isVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      gender: json['gender'],
      dob: json['dob'],
      profileImage: json['profile_image'],
      socialLinks: json['social_links'],
      isVerified: json['is_verified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'username': username,
      'email': email,
      'gender': gender,
      'dob': dob,
      'profile_image': profileImage,
      'social_links': socialLinks,
      'is_verified': isVerified,
    };
  }
}
