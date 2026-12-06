import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//import 'package:hargeisa_app/lib/core/localization/localization_controller.dart';
import 'package:provider/provider.dart';

import 'localization_controller.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// APPLICATION LOCALIZATION
/// ============================================================
///
/// Supported:
///   en = English
///   so = Soomaali
///
/// Translation files:
///   assets/asset/locales/en.json
///   assets/asset/locales/so.json
///
/// Owner decision 2026-12-05: Somali and English. A key missing in Somali
/// falls back to English, so the app never shows a raw key such as
/// auth.createAccount.
///
/// Usage:
///   context.l10n.appName
///   context.l10n.bookAppointment
///   context.l10n.t('home.title')
/// ============================================================

class AppLocalization {
  final String languageCode;
  final Map<String, dynamic> _translations;

  const AppLocalization({
    required this.languageCode,
    required Map<String, dynamic> translations,
  }) : _translations = translations;

  // ==========================================================
  // SUPPORTED LANGUAGES
  // ==========================================================

  static const List<String> supportedLanguageCodes = [
    'en',
    'so',
  ];

  static const String defaultLanguageCode = 'en';

  // ==========================================================
  // ASSET
  // ==========================================================

  static String assetPath(String languageCode) {
    return 'assets/asset/locales/$languageCode.json';
  }

  // ==========================================================
  // LOAD
  // ==========================================================

  static Future<AppLocalization> load(
    String languageCode,
  ) async {
    final normalizedCode =
        normalizeLanguageCode(languageCode);

    final chosen = await _readFile(normalizedCode);
    // English underneath: a key missing in the chosen language shows the
    // English text, never the key itself.
    final translations = normalizedCode == defaultLanguageCode
        ? chosen
        : mergeTranslations(await _readFile(defaultLanguageCode), chosen);

    return AppLocalization(
      languageCode: normalizedCode,
      translations: translations,
    );
  }

  static Future<Map<String, dynamic>> _readFile(String code) async {
    final text = await rootBundle.loadString(assetPath(code));
    // A byte-order mark at the start would make jsonDecode fail.
    final decoded = jsonDecode(text.startsWith('\uFEFF') ? text.substring(1) : text);
    if (decoded is! Map) {
      throw const FormatException(
        'Localization JSON root must be an object.',
      );
    }
    return Map<String, dynamic>.from(decoded);
  }

  /// Deep merge: values in [over] win; nested groups are merged key by key.
  static Map<String, dynamic> mergeTranslations(
    Map<String, dynamic> base,
    Map<String, dynamic> over,
  ) {
    final result = Map<String, dynamic>.from(base);
    over.forEach((key, value) {
      final existing = result[key];
      if (existing is Map && value is Map) {
        result[key] = mergeTranslations(
          Map<String, dynamic>.from(existing),
          Map<String, dynamic>.from(value),
        );
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  // ==========================================================
  // NORMALIZE
  // ==========================================================

  static String normalizeLanguageCode(
    String code,
  ) {
    final normalized =
        code.trim().toLowerCase();

    if (normalized == 'en' ||
        normalized.startsWith('en-')) {
      return 'en';
    }

    if (normalized == 'so' ||
        normalized.startsWith('so-')) {
      return 'so';
    }


    return defaultLanguageCode;
  }

  // ==========================================================
  // LANGUAGE
  // ==========================================================

  String get languageName {
    switch (languageCode) {
      case 'so':
        return 'Somali';
      case 'ar':
        return 'Arabic';
      default:
        return 'English';
    }
  }

  String get nativeLanguageName {
    switch (languageCode) {
      case 'so':
        return 'Soomaali';
      case 'ar':
        return 'العربية';
      default:
        return 'English';
    }
  }

  // ==========================================================
  // RTL
  // ==========================================================

  bool get isRtl {
    return languageCode == 'ar';
  }

  TextDirection get textDirection {
    return isRtl
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  // ==========================================================
  // GENERIC TRANSLATION
  // ==========================================================

  String t(
    String key, {
    Map<String, dynamic>? params,
    String? fallback,
  }) {
    dynamic value = _translations;

    for (final part in key.split('.')) {
      if (value is Map &&
          value.containsKey(part)) {
        value = value[part];
      } else {
        return fallback ?? key;
      }
    }

    if (value == null) {
      return fallback ?? key;
    }

    var result = value.toString();

    if (params != null) {
      for (final entry in params.entries) {
        result = result.replaceAll(
          '{${entry.key}}',
          entry.value.toString(),
        );
      }
    }

    return result;
  }

  // ==========================================================
  // APP
  // ==========================================================

  String get appName => t('app.name');

  String get tagline => t('app.tagline');

  String get welcome => t('app.welcome');

  String get goodMorning => t('app.goodMorning');

  String get goodAfternoon => t('app.goodAfternoon');

  String get goodEvening => t('app.goodEvening');

  // ==========================================================
  // COMMON
  // ==========================================================

  String get loading => t('common.loading');

  String get retry => t('common.retry');

  String get tryAgain => t('common.tryAgain');

  String get save => t('common.save');

  String get cancel => t('common.cancel');

  String get close => t('common.close');

  String get done => t('common.done');

  String get continueText => t('common.continue');

  String get back => t('common.back');

  String get next => t('common.next');

  String get confirm => t('common.confirm');

  String get submit => t('common.submit');

  String get edit => t('common.edit');

  String get delete => t('common.delete');

  String get remove => t('common.remove');

  String get search => t('common.search');

  String get filter => t('common.filter');

  String get refresh => t('common.refresh');

  String get viewAll => t('common.viewAll');

  String get seeAll => t('common.seeAll');

  String get viewDetails => t('common.viewDetails');

  String get details => t('common.details');

  String get yes => t('common.yes');

  String get no => t('common.no');

  String get ok => t('common.ok');

  String get or => t(
        'common.or',
        fallback: 'OR',
      );

  String get today => t('common.today');

  String get yesterday => t('common.yesterday');

  String get tomorrow => t('common.tomorrow');

  String get available => t('common.available');

  String get unavailable => t('common.unavailable');

  String get requiredField => t('common.required');

  String get optional => t('common.optional');

  String get male => t('common.male');

  String get female => t('common.female');

  String get maleAndFemale => t('common.maleAndFemale');

  String get from => t('common.from');

  String get to => t('common.to');

  String get date => t('common.date');

  String get time => t('common.time');

  String get status => t('common.status');

  String get name => t('common.name');

  String get phone => t('common.phone');

  String get email => t('common.email');

  String get address => t('common.address');

  String get location => t(
        'common.location',
        fallback: 'Location',
      );

  // ==========================================================
  // NAVIGATION
  // ==========================================================

  String get navigationHome => t('navigation.home');

  String get navigationAppointments =>
      t('navigation.appointments');

  String get navigationHealth => t('navigation.health');

  String get navigationInbox => t('navigation.inbox');

  String get navigationProfile =>
      t('navigation.profile');

  // ==========================================================
  // HOME
  // ==========================================================

  String get homeYourHealthOurPriority =>
      t('home.yourHealthOurPriority');

  String get homeQualityHealthcare =>
      t('home.qualityHealthcare');

  String get homeForABrighterTomorrow =>
      t('home.forABrighterTomorrow');

  String get homeExpertCare => t('home.expertCare');

  String get homeModernFacilities =>
      t('home.modernFacilities');

  String get homeHealthierSomaliland =>
      t('home.healthierSomaliland');

  String get homeBookAppointment =>
      t('home.bookAppointment');

  String get homeFindDoctor =>
      t('home.findDoctor');

  String get homeDepartments =>
      t('home.departments');

  String get homeEmergency =>
      t('home.emergency');

  String get homeUpcomingAppointment =>
      t('home.upcomingAppointment');

  String get homeOurDepartments =>
      t('home.ourDepartments');

  String get homeEmergencyServices =>
      t('home.emergencyServices');

  String get homeHealthInsights =>
      t('home.healthInsights');

  String get homeHealthNews =>
      t('home.healthNews');

  String get homeHealthAtAGlance =>
      t('home.healthAtAGlance');

  String get homeTrustedByCommunity =>
      t('home.trustedByCommunity');

  String get homePeopleCareCommunity =>
      t('home.peopleCareCommunity');

  String get homeWhyChooseUs =>
      t('home.whyChooseUs');

  String get homeExperiencedDoctors =>
      t('home.experiencedDoctors');

  String get homeModernFacilitiesCard =>
      t('home.modernFacilitiesCard');

  String get homePatientCenteredCare =>
      t('home.patientCenteredCare');

  String get homeTrustedCommunity =>
      t('home.trustedCommunity');

  // ==========================================================
  // APPOINTMENTS
  // ==========================================================

  String get appointments =>
      t('appointments.title');

  String get bookAppointment =>
      t('appointments.bookAppointment');

  String get upcomingAppointments =>
      t('appointments.upcoming');

  String get pastAppointments =>
      t('appointments.past');

  String get cancelledAppointments =>
      t('appointments.cancelled');

  String get appointmentConfirmed =>
      t('appointments.confirmed');

  String get appointmentPending =>
      t('appointments.pending');

  String get appointmentCompleted =>
      t('appointments.completed');

  String get appointmentCancelledStatus =>
      t('appointments.cancelledStatus');

  String get reschedule =>
      t('appointments.reschedule');

  String get cancelAppointment =>
      t('appointments.cancelAppointment');

  String get appointmentDetails =>
      t('appointments.appointmentDetails');

  String get chooseDepartment =>
      t('appointments.chooseDepartment');

  String get chooseDoctor =>
      t('appointments.chooseDoctor');

  String get chooseDate =>
      t('appointments.chooseDate');

  String get chooseTime =>
      t('appointments.chooseTime');

  String get dateAndTime =>
      t('appointments.dateAndTime');

  String get appointmentType =>
      t('appointments.appointmentType');

  String get reasonForVisit =>
      t('appointments.reasonForVisit');

  String get consultation =>
      t('appointments.consultation');

  String get followUp =>
      t('appointments.followUp');

  String get reviewAppointment =>
      t('appointments.reviewAppointment');

  String get confirmAppointment =>
      t('appointments.confirmAppointment');

  String get appointmentRequested =>
      t('appointments.appointmentRequested');

  String get appointmentBooked =>
      t('appointments.appointmentBooked');

  String get noUpcomingAppointments =>
      t('appointments.noUpcoming');

  String get noPastAppointments =>
      t('appointments.noPast');

  String get noCancelledAppointments =>
      t('appointments.noCancelled');

  // ==========================================================
  // HEALTH
  // ==========================================================

  String get health => t('health.title');

  String get healthOverview =>
      t('health.overview');

  String get medicalRecords =>
      t('health.medicalRecords');

  String get medications =>
      t('health.medications');

  String get results =>
      t('health.results');

  String get visits =>
      t('health.visits');

  String get allergies =>
      t('health.allergies');

  String get conditions =>
      t('health.conditions');

  String get currentMedications =>
      t('health.currentMedications');

  String get labResults =>
      t('health.labResults');

  String get imagingResults =>
      t('health.imagingResults');

  String get currentHospitalStay =>
      t('health.currentHospitalStay');

  String get noActiveAdmission =>
      t('health.noActiveAdmission');

  String get completeBloodCount =>
      t('health.completeBloodCount');

  String get prescription =>
      t('health.prescription');

  String get diagnosis =>
      t('health.diagnosis');

  String get clinicalNotes =>
      t('health.clinicalNotes');

  String get procedures =>
      t('health.procedures');

  String get carePlans =>
      t('health.carePlans');

  String get visitHistory =>
      t('health.visitHistory');

  // ==========================================================
  // INBOX
  // ==========================================================

  String get inbox => t('inbox.title');

  String get allNotifications =>
      t('inbox.all');

  String get appointmentNotifications =>
      t('inbox.appointments');

  String get healthNotifications =>
      t('inbox.health');

  String get hospitalNotifications =>
      t('inbox.hospital');

  String get noNotifications =>
      t('inbox.noNotifications');

  String get markAllAsRead =>
      t('inbox.markAllAsRead');

  String get clearNotifications =>
      t('inbox.clearNotifications');

  String get notificationSettings =>
      t('inbox.notificationSettings');

  String get appointmentReminder =>
      t('inbox.appointmentReminder');

  String get appointmentConfirmedNotification =>
      t('inbox.appointmentConfirmed');

  String get labResultAvailable =>
      t('inbox.labResultAvailable');

  String get prescriptionUpdated =>
      t('inbox.prescriptionUpdated');

  String get hospitalAnnouncement =>
      t('inbox.hospitalAnnouncement');

  // ==========================================================
  // PROFILE
  // ==========================================================

  String get profile => t('profile.title');

  String get welcomeBack =>
      t('profile.welcomeBack');

  String get patientNumber =>
      t('profile.patientNumber');

  String get editProfile =>
      t('profile.editProfile');

  String get myInformation =>
      t('profile.myInformation');

  String get personalDetails =>
      t('profile.personalDetails');

  String get contactInformation =>
      t('profile.contactInformation');

  String get addressProfile =>
      t('profile.address');

  String get emergencyContact =>
      t('profile.emergencyContact');

  String get account => t('profile.account');

  String get security => t('profile.security');

  String get changePassword =>
      t('profile.changePassword');

  String get language => t('profile.language');

  String get notifications =>
      t('profile.notifications');

  String get privacy => t('profile.privacy');

  String get privacySettings =>
      t('profile.privacySettings');

  String get dataPermissions =>
      t('profile.dataPermissions');

  String get consent => t('profile.consent');

  String get help => t('profile.help');

  String get helpCenter =>
      t('profile.helpCenter');

  String get contactHospital =>
      t('profile.contactHospital');

  String get faq => t('profile.faq');

  String get logout => t('profile.logout');

  String get logoutQuestion =>
      t('profile.logoutQuestion');

  // ==========================================================
  // DOCTORS
  // ==========================================================

  String get doctors => t('doctors.title');

  String get findDoctor => t('doctors.findDoctor');

  String get specialty => t('doctors.specialty');

  String get department => t('doctors.department');

  String get availability =>
      t('doctors.availability');

  String get experience => t('doctors.experience');

  String get qualifications =>
      t('doctors.qualifications');

  String get biography => t('doctors.biography');

  String get bookWithDoctor =>
      t('doctors.bookWithDoctor');

  // ==========================================================
  // DEPARTMENTS
  // ==========================================================

  String get departments =>
      t('departments.title');

  String get generalMedicine =>
      t('departments.generalMedicine');

  String get pediatrics =>
      t('departments.pediatrics');

  String get maternity =>
      t('departments.maternity');

  String get surgery =>
      t('departments.surgery');

  String get radiology =>
      t('departments.radiology');

  String get cardiology =>
      t('departments.cardiology');

  String get dental =>
      t('departments.dental');

  String get departmentServices =>
      t('departments.services');

  String get openingHours =>
      t('departments.openingHours');

  // ==========================================================
  // BILLING
  // ==========================================================

  String get billing =>
      t('billing.title');

  String get outstandingBills =>
      t('billing.outstanding');

  String get paidBills =>
      t('billing.paid');

  String get paymentHistory =>
      t('billing.history');

  String get invoice =>
      t('billing.invoice');

  String get amount =>
      t('billing.amount');

  String get paidAmount =>
      t('billing.paidAmount');

  String get balance =>
      t('billing.balance');

  String get receipt =>
      t('billing.receipt');

  String get payment =>
      t('billing.payment');

  String get payNow =>
      t('billing.payNow');

  // ==========================================================
  // EMERGENCY
  // ==========================================================

  String get emergencyServices =>
      t('emergency.title');

  String get available24Hours =>
      t('emergency.available24Hours');

  String get callEmergency =>
      t('emergency.callEmergency');

  String get emergencyDepartment =>
      t('emergency.department');

  String get emergencyInformation =>
      t('emergency.information');

  String get directions =>
      t('emergency.directions');

  // ==========================================================
  // AUTH
  // ==========================================================

  String get signIn => t('auth.signIn');

  String get signUp => t('auth.signUp');

  String get login => t('auth.login');

  String get register => t('auth.register');

  String get phoneNumber =>
      t('auth.phoneNumber');

  String get password =>
      t('auth.password');

  String get confirmPassword =>
      t('auth.confirmPassword');

  String get forgotPassword =>
      t('auth.forgotPassword');

  String get resetPassword =>
      t('auth.resetPassword');

  String get verifyAccount =>
      t('auth.verifyAccount');

  String get verificationCode =>
      t('auth.verificationCode');

  String get createAccount =>
      t('auth.createAccount');

  String get alreadyHaveAccount =>
      t('auth.alreadyHaveAccount');

  String get dontHaveAccount =>
      t('auth.dontHaveAccount');

  String get signOut =>
      t('auth.signOut');

  String get continueAsGuest =>
      t('auth.continueAsGuest');

  // ==========================================================
  // PATIENT REGISTRATION
  // ==========================================================

  String get patientRegistration =>
      t('patientRegistration.title');

  String get fullName =>
      t('patientRegistration.fullName');

  String get dateOfBirth =>
      t('patientRegistration.dateOfBirth');

  String get sex =>
      t('patientRegistration.sex');

  String get addressField =>
      t('patientRegistration.address');

  String get emergencyContactName =>
      t('patientRegistration.emergencyContactName');

  String get emergencyContactPhone =>
      t('patientRegistration.emergencyContactPhone');

  String get registrationComplete =>
      t('patientRegistration.complete');

  String get consentText =>
      t('patientRegistration.consent');

  // ==========================================================
  // HEALTHCARE
  // ==========================================================

  String get doctor =>
      t('healthcare.doctor');

  String get nurse =>
      t('healthcare.nurse');

  String get patient =>
      t('healthcare.patient');

  String get hospital =>
      t('healthcare.hospital');

  String get room =>
      t('healthcare.room');

  String get ward =>
      t('healthcare.ward');

  String get bed =>
      t('healthcare.bed');

  String get medication =>
      t('healthcare.medication');

  String get laboratory =>
      t('healthcare.laboratory');

  String get imaging =>
      t('healthcare.imaging');

  String get diagnosisLabel =>
      t('healthcare.diagnosis');

  String get statusLabel =>
      t('healthcare.status');

  String get active =>
      t('healthcare.active');

  String get completed =>
      t('healthcare.completed');

  String get pending =>
      t('healthcare.pending');

  String get confirmed =>
      t('healthcare.confirmed');

  String get followUpLabel =>
      t('healthcare.followUp');

  String get consultationLabel =>
      t('healthcare.consultation');

  String get admission =>
      t('healthcare.admission');

  String get discharge =>
      t('healthcare.discharge');

  String get encounter =>
      t('healthcare.encounter');

  String get visit =>
      t('healthcare.visit');

  // ==========================================================
  // VALIDATION
  // ==========================================================

  String get validationRequired =>
      t('validation.required');

  String get invalidEmail =>
      t('validation.invalidEmail');

  String get invalidPhone =>
      t('validation.invalidPhone');

  String get passwordTooShort =>
      t('validation.passwordTooShort');

  String get passwordsDoNotMatch =>
      t('validation.passwordsDoNotMatch');

  String get invalidDate =>
      t('validation.invalidDate');

  String get selectOption =>
      t('validation.selectOption');

  String get selectDepartmentValidation =>
      t('validation.selectDepartment');

  String get selectDoctorValidation =>
      t('validation.selectDoctor');

  String get selectDateValidation =>
      t('validation.selectDate');

  String get selectTimeValidation =>
      t('validation.selectTime');

  // ==========================================================
  // ERRORS
  // ==========================================================

  String get somethingWentWrong =>
      t('errors.somethingWentWrong');

  String get networkError =>
      t('errors.network');

  String get unauthorized =>
      t('errors.unauthorized');

  String get forbidden =>
      t('errors.forbidden');

  String get notFound =>
      t('errors.notFound');

  String get serverError =>
      t('errors.server');

  String get invalidData =>
      t('errors.invalidData');

  String get tryAgainLater =>
      t('errors.tryAgainLater');

  // ==========================================================
  // RAW
  // ==========================================================

  Map<String, dynamic> get raw {
    return Map<String, dynamic>.from(
      _translations,
    );
  }

  bool hasKey(String key) {
    dynamic value = _translations;

    for (final part in key.split('.')) {
      if (value is Map &&
          value.containsKey(part)) {
        value = value[part];
      } else {
        return false;
      }
    }

    return value != null;
  }
}

/// ============================================================
/// context.l10n
/// ============================================================
///
/// LocalizationProvider puts AppLocalization itself into the
/// widget tree. This extension reads that value directly.
///
/// This avoids _LocalizationInherited completely.
/// ============================================================
class AppLocalizationInherited
    extends InheritedWidget {
  final AppLocalization localization;

  const AppLocalizationInherited({
    super.key,
    required this.localization,
    required super.child,
  });

  @override
  bool updateShouldNotify(
    AppLocalizationInherited oldWidget,
  ) {
    return oldWidget.localization.languageCode !=
        localization.languageCode;
  }
}

extension AppLocalizationContext on BuildContext {
  AppLocalization get l10n {
    // 1. Try to depend on the InheritedWidget (this makes the UI rebuild on language change)
    final inherited = dependOnInheritedWidgetOfExactType<AppLocalizationInherited>();
    if (inherited != null) {
      return inherited.localization;
    }
    // 2. Fallback to reading the controller directly
    return read<LocalizationController>().localization;
  }
}