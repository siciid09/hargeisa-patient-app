import 'package:flutter/material.dart';

import 'profile_controller.dart';
import 'profile_models.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileData profile;
  final ProfileController controller;

  const EditProfilePage({
    super.key,
    required this.profile,
    required this.controller,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  static const primaryGreen = Color(0xFF009E49);
  static const darkGreen = Color(0xFF007A38);
  static const darkText = Color(0xFF17212A);
  static const secondaryText = Color(0xFF66747D);
  static const background = Color(0xFFF7FAF8);

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController firstName;
  late final TextEditingController middleName;
  late final TextEditingController lastName;
  late final TextEditingController preferredName;
  late final TextEditingController dateOfBirth;
  late final TextEditingController genderIdentity;
  late final TextEditingController nationality;
  late final TextEditingController occupation;
  late final TextEditingController email;
  late final TextEditingController phone;
  late final TextEditingController address;
  late final TextEditingController emergencyName;
  late final TextEditingController emergencyPhone;

  String? sexAtBirth;
  String? maritalStatus;
  String? preferredLanguage;

  @override
  void initState() {
    super.initState();
    final patient = widget.profile.patient;
    final account = widget.profile.account;

    // --- SMART FALLBACK: Pull name from account if patient record is empty ---
    String fName = patient?.firstName ?? '';
    String lName = patient?.lastName ?? '';

    if (fName.isEmpty && account.displayName != null && account.displayName!.isNotEmpty) {
      final parts = account.displayName!.trim().split(' ');
      fName = parts.first;
      if (parts.length > 1) {
        lName = parts.sublist(1).join(' ');
      }
    }

    firstName = TextEditingController(text: fName);
    middleName = TextEditingController(text: patient?.middleName ?? '');
    lastName = TextEditingController(text: lName);
    preferredName = TextEditingController(text: patient?.preferredName ?? '');
    dateOfBirth = TextEditingController(text: patient?.dateOfBirth ?? '');
    genderIdentity = TextEditingController(text: patient?.genderIdentity ?? '');
    nationality = TextEditingController(text: patient?.nationality ?? '');
    occupation = TextEditingController(text: patient?.occupation ?? '');
    
    email = TextEditingController(text: account.email ?? '');
    phone = TextEditingController(text: account.phone ?? '');
    
    // Prefer patient address/emergency, fallback to account
    address = TextEditingController(
      text: (patient?.address?.isNotEmpty == true ? patient!.address : account.address) ?? '',
    );
    emergencyName = TextEditingController(
      text: (patient?.emergencyContactName?.isNotEmpty == true ? patient!.emergencyContactName : account.emergencyContactName) ?? '',
    );
    emergencyPhone = TextEditingController(
      text: (patient?.emergencyContactPhone?.isNotEmpty == true ? patient!.emergencyContactPhone : account.emergencyContactPhone) ?? '',
    );

    sexAtBirth = patient?.sexAtBirth;
    maritalStatus = patient?.maritalStatus;
    preferredLanguage = patient?.preferredLanguage;
  }

  @override
  void dispose() {
    firstName.dispose();
    middleName.dispose();
    lastName.dispose();
    preferredName.dispose();
    dateOfBirth.dispose();
    genderIdentity.dispose();
    nationality.dispose();
    occupation.dispose();
    email.dispose();
    phone.dispose();
    address.dispose();
    emergencyName.dispose();
    emergencyPhone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Edit Profile',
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
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 35),
          children: [
            _section('Personal details'),
            _textField(firstName, 'First name', Icons.person_outline_rounded, required: true),
            _textField(middleName, 'Middle name', Icons.person_outline_rounded),
            _textField(lastName, 'Last name', Icons.person_outline_rounded),
            _textField(preferredName, 'Preferred name', Icons.badge_outlined),
            _dateField(),
            _dropdownField(
              label: 'Sex at birth',
              value: sexAtBirth,
              items: const ['male', 'female', 'intersex', 'unknown'],
              onChanged: (value) => setState(() => sexAtBirth = value),
            ),
            _textField(genderIdentity, 'Gender identity', Icons.transgender_rounded),
            _dropdownField(
              label: 'Marital status',
              value: maritalStatus,
              items: const ['single', 'married', 'divorced', 'widowed', 'separated'],
              onChanged: (value) => setState(() => maritalStatus = value),
            ),
            _textField(nationality, 'Nationality', Icons.public_rounded),
            _textField(occupation, 'Occupation', Icons.work_outline_rounded),
            _dropdownField(
              label: 'Preferred language',
              value: preferredLanguage,
              items: const ['en', 'so', 'ar'],
              onChanged: (value) => setState(() => preferredLanguage = value),
            ),
            const SizedBox(height: 18),
            _section('Contact information'),
            _textField(email, 'Email address', Icons.email_outlined),
            _textField(phone, 'Phone number', Icons.phone_outlined),
            _textField(
              address,
              'Address',
              Icons.location_on_outlined,
              maxLines: 3,
            ),
            const SizedBox(height: 18),
            _section('Emergency contact'),
            _textField(emergencyName, 'Contact name', Icons.contact_emergency_outlined),
            _textField(emergencyPhone, 'Contact phone', Icons.phone_callback_outlined),
            const SizedBox(height: 22),
            _saveButton(),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: darkText,
          fontSize: 17,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _textField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool required = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        textInputAction: maxLines > 1 ? TextInputAction.newline : TextInputAction.next,
        validator: required
            ? (value) => value == null || value.trim().isEmpty
                ? '$label is required.'
                : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: secondaryText),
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

  Widget _dateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: dateOfBirth,
        readOnly: true,
        onTap: _pickDate,
        decoration: InputDecoration(
          labelText: 'Date of birth',
          prefixIcon: const Icon(Icons.calendar_today_outlined, color: secondaryText),
          suffixIcon: dateOfBirth.text.isEmpty
              ? null
              : IconButton(
                  onPressed: () => setState(() => dateOfBirth.clear()),
                  icon: const Icon(Icons.clear_rounded),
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
        ),
      ),
    );
  }

  Widget _dropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final safeValue = items.contains(value) ? value : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: safeValue,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
          ),
        ),
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _saveButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: widget.controller.isSaving ? null : _save,
        icon: widget.controller.isSaving
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.save_outlined),
        label: Text(
          widget.controller.isSaving ? 'Saving...' : 'Save changes',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    DateTime initialDate = DateTime.now().subtract(const Duration(days: 365 * 25));
    final existing = DateTime.tryParse(dateOfBirth.text);
    if (existing != null) initialDate = existing;

    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: initialDate,
    );

    if (picked != null) {
      setState(() {
        dateOfBirth.text =
            '${picked.year.toString().padLeft(4, '0')}-'
            '${picked.month.toString().padLeft(2, '0')}-'
            '${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final request = ProfileUpdateRequest(
      firstName: firstName.text,
      middleName: middleName.text,
      lastName: lastName.text,
      preferredName: preferredName.text,
      sexAtBirth: sexAtBirth,
      genderIdentity: genderIdentity.text,
      dateOfBirth: dateOfBirth.text.isEmpty ? null : dateOfBirth.text,
      maritalStatus: maritalStatus,
      nationality: nationality.text,
      occupation: occupation.text,
      preferredLanguage: preferredLanguage,
      email: email.text,
      phone: phone.text,
      address: address.text,
      emergencyContactName: emergencyName.text,
      emergencyContactPhone: emergencyPhone.text,
    );

    final result = await widget.controller.update(request);

    if (!mounted) return;

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.controller.errorMessage ?? 'Unable to save your profile.',
          ),
        ),
      );
      return;
    }

    final messages = <String>['Profile updated successfully.'];
    if (result.emailPending != null) {
      messages.add('Check your email to confirm the new address.');
    }
    if (result.phonePending != null) {
      messages.add('Check your phone to confirm the new number.');
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(messages.join(' '))),
    );

    Navigator.pop(context);
  }
}