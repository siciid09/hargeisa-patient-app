import 'package:flutter/material.dart';

import 'profile_controller.dart';
import 'profile_models.dart';

class ChangePasswordPage extends StatefulWidget {
  final ProfileController controller;

  const ChangePasswordPage({
    super.key,
    required this.controller,
  });

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  static const primaryGreen = Color(0xFF009E49);
  static const darkGreen = Color(0xFF007A38);
  static const darkText = Color(0xFF17212A);
  static const secondaryText = Color(0xFF66747D);
  static const background = Color(0xFFF7FAF8);

  final formKey = GlobalKey<FormState>();
  final current = TextEditingController();
  final next = TextEditingController();
  final confirm = TextEditingController();

  bool hideCurrent = true;
  bool hideNext = true;
  bool hideConfirm = true;

  @override
  void dispose() {
    current.dispose();
    next.dispose();
    confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Change Password',
          style: TextStyle(
            color: darkText,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: darkGreen),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 35),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: darkGreen,
                    size: 26,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Your current password is verified before the new password is applied.',
                      style: TextStyle(
                        color: secondaryText,
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _passwordField(
              controller: current,
              label: 'Current password',
              hidden: hideCurrent,
              onToggle: () => setState(() => hideCurrent = !hideCurrent),
            ),
            _passwordField(
              controller: next,
              label: 'New password',
              hidden: hideNext,
              onToggle: () => setState(() => hideNext = !hideNext),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Enter a new password.';
                if (value.length < 8) return 'Use at least 8 characters.';
                return null;
              },
            ),
            _passwordField(
              controller: confirm,
              label: 'Confirm new password',
              hidden: hideConfirm,
              onToggle: () => setState(() => hideConfirm = !hideConfirm),
              validator: (value) {
                if (value != next.text) return 'Passwords do not match.';
                return null;
              },
            ),
            const SizedBox(height: 16),
            const Text(
              'Use at least 8 characters and avoid reusing your current password.',
              style: TextStyle(
                color: secondaryText,
                fontSize: 10.5,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: widget.controller.isChangingPassword
                    ? null
                    : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: widget.controller.isChangingPassword
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Update password',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _passwordField({
    required TextEditingController controller,
    required String label,
    required bool hidden,
    required VoidCallback onToggle,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        obscureText: hidden,
        validator: validator ??
            (value) => value == null || value.isEmpty
                ? '$label is required.'
                : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.lock_outline_rounded, color: secondaryText),
          suffixIcon: IconButton(
            onPressed: onToggle,
            icon: Icon(
              hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: secondaryText,
            ),
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide(color: primaryGreen, width: 1.4),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!formKey.currentState!.validate()) return;

    final ok = await widget.controller.changePassword(
      ChangePasswordRequest(
        currentPassword: current.text,
        newPassword: next.text,
        confirmPassword: confirm.text,
      ),
    );

    if (!mounted) return;

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.controller.errorMessage ?? 'Unable to change password.',
          ),
        ),
      );
      return;
    }

    Navigator.pop(context, true);
  }
}
