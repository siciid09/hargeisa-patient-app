// Translation checks: the app must never show a raw key such as
// auth.createAccount. Every key the code asks for must be in English and
// Somali, and Somali must have every English key.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hargeisa_app/auth/auth_controller.dart';
import 'package:hargeisa_app/profile/app_services.dart';

Map<String, String> _flatten(Map<String, dynamic> map, [String prefix = '']) {
  final out = <String, String>{};
  map.forEach((key, value) {
    final path = prefix.isEmpty ? key : '$prefix.$key';
    if (value is Map) {
      out.addAll(_flatten(Map<String, dynamic>.from(value), path));
    } else {
      out[path] = '$value';
    }
  });
  return out;
}

Map<String, String> _load(String code) {
  final file = File('assets/asset/locales/$code.json');
  final text = file.readAsStringSync();
  return _flatten(Map<String, dynamic>.from(jsonDecode(text) as Map));
}

Set<String> _keysUsedInCode() {
  final keys = <String>{};
  // t('a.b'), t("a.b"), and t(\n 'a.b' over lines; interpolated keys are left out.
  final pattern = RegExp(r'''\bt\(\s*['"]([A-Za-z0-9_]+(?:\.[A-Za-z0-9_]+)+)['"]''');
  for (final entity in Directory('lib').listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    for (final m in pattern.allMatches(entity.readAsStringSync())) {
      keys.add(m.group(1)!);
    }
  }
  return keys;
}

void main() {
  final en = _load('en');
  final so = _load('so');

  test('language files have no byte-order mark', () {
    for (final code in ['en', 'so']) {
      final text = File('assets/asset/locales/$code.json').readAsStringSync();
      expect(text.startsWith('\uFEFF'), isFalse, reason: code);
    }
  });

  test('every key used in the code is in English and Somali', () {
    final used = _keysUsedInCode();
    expect(used.length, greaterThan(100));
    final missingEn = used.where((k) => !en.containsKey(k)).toList()..sort();
    final missingSo = used.where((k) => !so.containsKey(k)).toList()..sort();
    expect(missingEn, isEmpty, reason: 'missing in en.json');
    expect(missingSo, isEmpty, reason: 'missing in so.json');
  });

  test('Somali has every English key and no empty text', () {
    final missing = en.keys.where((k) => !so.containsKey(k)).toList()..sort();
    expect(missing, isEmpty);
    expect(en.entries.where((e) => e.value.trim().isEmpty).map((e) => e.key), isEmpty);
    expect(so.entries.where((e) => e.value.trim().isEmpty).map((e) => e.key), isEmpty);
  });

  test('appointment status words exist for every status', () {
    for (final s in ['confirmed', 'pending', 'completed', 'cancelled', 'rescheduled', 'noShow', 'unknown', 'waitingForReception']) {
      expect(en.containsKey('appointments.$s'), isTrue, reason: 'en appointments.$s');
      expect(so.containsKey('appointments.$s'), isTrue, reason: 'so appointments.$s');
    }
  });

  test('reception code: 8 letters or numbers, spaces and dashes ignored', () {
    expect(AuthController.normalizeCode(' ab12-cd34 '), 'AB12CD34');
  });

  test('release builds accept only an https server address', () {
    expect(AppServices.isSafeAddress('https://hospital.example/api/v1', release: true), isTrue);
    expect(AppServices.isSafeAddress('http://hospital.example/api/v1', release: true), isFalse);
    expect(AppServices.isSafeAddress('', release: true), isFalse);
    expect(AppServices.isSafeAddress('http://10.0.2.2:3000/api/v1', release: false), isTrue);
  });
}
