import 'package:hargeisa_app/lib/core/network/api_client.dart';

import 'profile_models.dart';

class ProfileService {
  final ApiClient apiClient;

  const ProfileService({required this.apiClient});

  Future<ProfileData> getProfile() async {
    final response = await apiClient.get<Map<String, dynamic>>(
      '/profile',
      dataParser: _mapParser,
    );

    return ProfileData.fromJson(response.requireData());
  }

  Future<ProfileUpdateResult> updateProfile(
    ProfileUpdateRequest request,
  ) async {
    final response = await apiClient.patch<Map<String, dynamic>>(
      '/profile',
      body: request.toJson(),
      dataParser: _mapParser,
    );

    return ProfileUpdateResult.fromJson(response.requireData());
  }

  Future<void> changePassword(
    ChangePasswordRequest request,
  ) async {
    await apiClient.post<Map<String, dynamic>>(
      '/profile/password',
      body: request.toJson(),
      dataParser: _mapParser,
    );
  }

  Map<String, dynamic> _mapParser(dynamic json) {
    if (json is Map) {
      return Map<String, dynamic>.from(json);
    }
    throw const FormatException('Invalid profile API response.');
  }
}
