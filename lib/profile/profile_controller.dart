import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart'; // Added to listen to AuthState
import 'package:hargeisa_app/lib/core/network/api_exception.dart';

import 'profile_models.dart';
import 'profile_service.dart';

class ProfileController extends ChangeNotifier {
  final ProfileService profileService;
  final AuthService authService;

  ProfileData? profile;
  bool isLoading = false;
  bool isSaving = false;
  bool isChangingPassword = false;
  String? errorMessage;

  ProfileController({
    required this.profileService,
    required this.authService,
  }) {
    // --- ADDED: Tell the controller to actively listen to login/logout events ---
    authService.addListener(_onAuthStateChanged);
  }

  bool get hasProfile => profile != null;
  bool get isAuthenticated => authService.isAuthenticated;

  // --- ADDED: Automatically wake up and fetch data when the user logs in ---
  void _onAuthStateChanged(AuthState state) {
    if (state.isAuthenticated && profile == null) {
      load(); // Automatically fetch the profile data now that we are logged in!
    } else if (!state.isAuthenticated && profile != null) {
      profile = null;
      notifyListeners(); // Erase profile from the screen on logout
    } else {
      notifyListeners(); // Keep UI in sync with auth changes
    }
  }

  Future<void> load() async {
    if (!authService.isAuthenticated) {
      profile = null;
      errorMessage = 'Please sign in to view your profile.';
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      profile = await profileService.getProfile();
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to load your profile. Please try again.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<ProfileUpdateResult?> update(
    ProfileUpdateRequest request,
  ) async {
    isSaving = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await profileService.updateProfile(request);
      profile = result.profile;

      // Keep AuthService's cached identity synchronized with the server.
      if (authService.isAuthenticated) {
        try {
          await authService.fetchCurrentUser();
        } catch (_) {
          // Profile data itself was successfully saved. The next restore
          // will reconcile the auth state again.
        }
      }

      return result;
    } on ApiException catch (error) {
      errorMessage = error.message;
      return null;
    } catch (_) {
      errorMessage = 'Unable to update your profile. Please try again.';
      return null;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> changePassword(
    ChangePasswordRequest request,
  ) async {
    isChangingPassword = true;
    errorMessage = null;
    notifyListeners();

    try {
      await profileService.changePassword(request);
      return true;
    } on ApiException catch (error) {
      errorMessage = error.message;
      return false;
    } catch (_) {
      errorMessage = 'Unable to change your password. Please try again.';
      return false;
    } finally {
      isChangingPassword = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await authService.logout();
    profile = null;
    errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    // --- ADDED: Remove the listener when the controller is destroyed ---
    authService.removeListener(_onAuthStateChanged);
    super.dispose();
  }
}