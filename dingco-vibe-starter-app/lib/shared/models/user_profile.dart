import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

/// 사용자 프로필 모델
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String email,
    String? username,
    String? fullName,
    String? avatarUrl,
    String? bio,
    @Default(false) bool isPremium,
    DateTime? premiumExpiresAt,
    @Default(0) int totalProjects,
    @Default(0) int completedProjects,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}