import 'package:flutter/foundation.dart';

import 'auth_service.dart';
import 'auth_state.dart';

enum AuthMode {
  signIn,
  signUp,
}

class AuthController extends ChangeNotifier {
  final AuthService authService;

  AuthController({
    required this.authService,
  });

  AuthMode _mode = AuthMode.signIn;

  bool _isLoading = false;

  bool _obscurePassword = true;

  bool _obscureConfirmPassword = true;

  String? _errorMessage;

  String? _successMessage;

  AuthState? _authState;

  String fullName = '';

  /// The one-time code from hospital reception (needed to create an account).
  String receptionCode = '';

  /// Language for the new account ('en' or 'so').
  String? languageCode;

  String phone = '';

  String email = '';

  String password = '';

  String confirmPassword = '';

  AuthMode get mode => _mode;

  bool get isSignIn =>
      _mode == AuthMode.signIn;

  bool get isSignUp =>
      _mode == AuthMode.signUp;

  bool get isLoading =>
      _isLoading;

  bool get obscurePassword =>
      _obscurePassword;

  bool get obscureConfirmPassword =>
      _obscureConfirmPassword;

  String? get errorMessage =>
      _errorMessage;

  String? get successMessage =>
      _successMessage;

  AuthState? get authState =>
      _authState;

  bool get isAuthenticated =>
      _authState?.isAuthenticated ??
      false;

  String? get accessToken =>
      _authState?.accessToken;

  String? get userId =>
      _authState?.userId;

  String? get patientId =>
      _authState?.patientId;

  String? get patientNumber =>
      _authState?.patientNumber;

  String? get displayName =>
      _authState?.displayName;

  void setMode(
    AuthMode mode,
  ) {
    if (_mode == mode) {
      return;
    }

    _mode = mode;
    _clearMessages();

    notifyListeners();
  }

  void toggleMode() {
    setMode(
      isSignIn
          ? AuthMode.signUp
          : AuthMode.signIn,
    );
  }

  void togglePasswordVisibility() {
    _obscurePassword =
        !_obscurePassword;

    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword =
        !_obscureConfirmPassword;

    notifyListeners();
  }

  void setFullName(
    String value,
  ) {
    fullName = value;
    _clearMessages();

    notifyListeners();
  }

  void setPhone(
    String value,
  ) {
    phone = value;
    _clearMessages();

    notifyListeners();
  }

  void setEmail(
    String value,
  ) {
    email = value;
    _clearMessages();

    notifyListeners();
  }

  void setPassword(
    String value,
  ) {
    password = value;
    _clearMessages();

    notifyListeners();
  }

  void setConfirmPassword(
    String value,
  ) {
    confirmPassword = value;
    _clearMessages();

    notifyListeners();
  }

  void setReceptionCode(
    String value,
  ) {
    receptionCode = value;
    _clearMessages();

    notifyListeners();
  }

  /// Spaces, dashes and small letters do not matter: 8 letters and numbers.
  static String normalizeCode(String code) =>
      code.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  String? validateReceptionCode() {
    if (!isSignUp) {
      return null;
    }

    if (receptionCode.trim().isEmpty) {
      return 'Type the code from reception.';
    }

    if (normalizeCode(receptionCode).length != 8) {
      return 'The code has 8 letters and numbers, for example ABCD-2345.';
    }

    return null;
  }

  String? validateFullName() {
    if (!isSignUp) {
      return null;
    }

    if (fullName.trim().isEmpty) {
      return 'Full name is required.';
    }

    if (fullName.trim().length < 2) {
      return 'Please enter your full name.';
    }

    return null;
  }

  String? validatePhone() {
    if (!isSignUp) {
      return null;
    }

    // Optional: the hospital record already has the patient's details.
    if (phone.trim().isEmpty) {
      return null;
    }

    final normalized =
        phone.trim();

    if (normalized.length < 7) {
      return 'Enter a valid phone number.';
    }

    return null;
  }

  String? validateEmail() {
    if (email.trim().isEmpty) {
      return 'Email is required.';
    }

    final pattern = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    if (!pattern.hasMatch(
      email.trim(),
    )) {
      return 'Enter a valid email address.';
    }

    return null;
  }

  String? validatePassword() {
    if (password.isEmpty) {
      return 'Password is required.';
    }

    if (password.length < 8) {
      return 'Password must be at least 8 characters.';
    }

    return null;
  }

  String? validateConfirmPassword() {
    if (!isSignUp) {
      return null;
    }

    if (confirmPassword.isEmpty) {
      return 'Please confirm your password.';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match.';
    }

    return null;
  }

  bool validateForm() {
    _clearMessages();

    if (isSignUp) {
      final codeError =
          validateReceptionCode();

      if (codeError != null) {
        _errorMessage =
            codeError;
        notifyListeners();
        return false;
      }

      final phoneError =
          validatePhone();

      if (phoneError != null) {
        _errorMessage =
            phoneError;
        notifyListeners();
        return false;
      }
    }

    final emailError =
        validateEmail();

    if (emailError != null) {
      _errorMessage =
          emailError;
      notifyListeners();
      return false;
    }

    final passwordError =
        validatePassword();

    if (passwordError != null) {
      _errorMessage =
          passwordError;
      notifyListeners();
      return false;
    }

    final confirmError =
        validateConfirmPassword();

    if (confirmError != null) {
      _errorMessage =
          confirmError;
      notifyListeners();
      return false;
    }

    return true;
  }

  Future<bool> submit() async {
    if (_isLoading) {
      return false;
    }

    if (!validateForm()) {
      return false;
    }

    _isLoading = true;
    _clearMessages();

    notifyListeners();

    try {
      if (isSignIn) {
        return await _submitSignIn();
      }

      return await _submitSignUp();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> _submitSignIn() async {
    try {
      final state =
          await authService.login(
        identifier: email.trim(),
        password: password,
      );

      _authState = state;

      if (!state.isAuthenticated) {
        _errorMessage =
            state.errorMessage ??
            'Unable to sign in.';

        return false;
      }

      _successMessage =
          'Welcome back.';

      return true;
    } catch (e) {
      _authState = AuthState.error(
        message:
            _cleanErrorMessage(
          e,
          fallback:
              'Unable to sign in. Please try again.',
        ),
      );

      _errorMessage =
          _authState!.errorMessage;

      return false;
    }
  }

  Future<bool> _submitSignUp() async {
    try {
      final state =
          await authService.register(
        receptionCode:
            receptionCode.trim(),
        locale: languageCode,
        phone:
            phone.trim(),
        email:
            email.trim().isEmpty
                ? null
                : email.trim(),
        password:
            password,
      );

      _authState = state;

      if (state.hasError) {
        _errorMessage =
            state.errorMessage ??
            'Unable to create your account.';

        return false;
      }

      if (state.isAuthenticated) {
        _successMessage =
            'Your account has been created.';

        return true;
      }

      _successMessage =
          'Your account was created. Please complete verification to continue.';

      return true;
    } catch (e) {
      _authState = AuthState.error(
        message:
            _cleanErrorMessage(
          e,
          fallback:
              'Unable to create your account. Please try again.',
        ),
      );

      _errorMessage =
          _authState!.errorMessage;

      return false;
    }
  }

  Future<bool> restoreSession() async {
    _isLoading = true;
    _clearMessages();

    notifyListeners();

    try {
      final state =
          await authService.restoreSession();

      _authState = state;

      return state.isAuthenticated;
    } catch (e) {
      _authState = AuthState.error(
        message:
            _cleanErrorMessage(
          e,
          fallback:
              'Unable to restore your session.',
        ),
      );

      _errorMessage =
          _authState!.errorMessage;

      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> refreshSession() async {
    try {
      final refreshed =
          await authService.refreshSession();

      if (!refreshed) {
        return false;
      }

      _authState =
          authService.state;

      return _authState
              ?.isAuthenticated ??
          false;
    } catch (e) {
      _errorMessage =
          _cleanErrorMessage(
        e,
        fallback:
            'Unable to refresh your session.',
      );

      notifyListeners();

      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    _clearMessages();

    notifyListeners();

    try {
      await authService.logout();

      _authState =
          const AuthState
              .unauthenticated();
    } catch (e) {
      _errorMessage =
          _cleanErrorMessage(
        e,
        fallback:
            'Unable to sign out completely.',
      );

      _authState =
          const AuthState
              .unauthenticated();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> fetchCurrentUser() async {
    try {
      final state =
          await authService
              .fetchCurrentUser();

      _authState = state;

      return state.isAuthenticated;
    } catch (e) {
      _errorMessage =
          _cleanErrorMessage(
        e,
        fallback:
            'Unable to load your account.',
      );

      notifyListeners();

      return false;
    }
  }

  void continueAsGuest() {
    _authState =
        const AuthState
            .unauthenticated();

    _errorMessage = null;
    _successMessage =
        'Continuing as guest.';

    notifyListeners();
  }

  void requestPasswordReset() {
    _errorMessage = null;
    _successMessage =
        'Password reset is not connected yet.';

    notifyListeners();
  }

  void clearMessages() {
    _clearMessages();
    notifyListeners();
  }

  void resetForm() {
    fullName = '';
    receptionCode = '';
    phone = '';
    email = '';
    password = '';
    confirmPassword = '';

    _clearMessages();

    notifyListeners();
  }

  void _clearMessages() {
    _errorMessage = null;
    _successMessage = null;
  }

  String _cleanErrorMessage(
    Object error, {
    required String fallback,
  }) {
    final message =
        error.toString().trim();

    if (message.isEmpty) {
      return fallback;
    }

    if (message.startsWith(
      'Exception: ',
    )) {
      return message.substring(
        'Exception: '.length,
      );
    }

    return message;
  }

  @override
  void dispose() {
    super.dispose();
  }
}