import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Immutable snapshot of the authenticated account information shown by the
/// Settings screen. No sensitive token values are exposed to the UI.
@immutable
class SettingsUserSnapshot {
  final String? displayName;
  final String? email;
  final String? phone;
  final String? patientNumber;
  final String? patientId;
  final bool isAuthenticated;

  const SettingsUserSnapshot({
    required this.displayName,
    required this.email,
    required this.phone,
    required this.patientNumber,
    required this.patientId,
    required this.isAuthenticated,
  });

  const SettingsUserSnapshot.signedOut()
      : displayName = null,
        email = null,
        phone = null,
        patientNumber = null,
        patientId = null,
        isAuthenticated = false;

  factory SettingsUserSnapshot.fromValues({
    String? displayName,
    String? email,
    String? phone,
    String? patientNumber,
    String? patientId,
    required bool isAuthenticated,
  }) {
    return SettingsUserSnapshot(
      displayName: _clean(displayName),
      email: _clean(email),
      phone: _clean(phone),
      patientNumber: _clean(patientNumber),
      patientId: _clean(patientId),
      isAuthenticated: isAuthenticated,
    );
  }

  String get safeDisplayName {
    final value = _clean(displayName);
    return value ?? 'Patient';
  }

  String get initials {
    final value = safeDisplayName.trim();
    if (value.isEmpty) return 'P';
    final parts = value.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'.toUpperCase();
  }

  SettingsUserSnapshot copyWith({
    String? displayName,
    String? email,
    String? phone,
    String? patientNumber,
    String? patientId,
    bool? isAuthenticated,
  }) {
    return SettingsUserSnapshot(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      patientNumber: patientNumber ?? this.patientNumber,
      patientId: patientId ?? this.patientId,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

@immutable
class SettingsItemModel {
  final String id;
  final String title;
  final String subtitle;
  final String? value;
  final IconData icon;
  final bool destructive;
  final bool enabled;

  const SettingsItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.value,
    this.destructive = false,
    this.enabled = true,
  });
}

@immutable
class SettingsSectionModel {
  final String id;
  final String title;
  final List<SettingsItemModel> items;

  const SettingsSectionModel({
    required this.id,
    required this.title,
    required this.items,
  });
}

@immutable
class SettingsSupportInfo {
  final String title;
  final String description;
  final String appName;
  final String appVersionLabel;

  const SettingsSupportInfo({
    required this.title,
    required this.description,
    required this.appName,
    required this.appVersionLabel,
  });

  const SettingsSupportInfo.defaultValue()
      : title = 'Hargeisa Group Hospital',
        description = 'Patient portal support and account assistance.',
        appName = 'Hargeisa Group Hospital Patient Portal',
        appVersionLabel = 'Patient Portal';
}

String? _clean(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}
