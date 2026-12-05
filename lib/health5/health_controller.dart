import 'package:flutter/foundation.dart';

import '../lib/core/network/api_exception.dart';
import '../lib/core/network/api_client.dart';
import '../profile/app_services.dart';
import 'health_models.dart';

class HealthController extends ChangeNotifier {
  final ApiClient apiClient;

  HealthController({
    ApiClient? apiClient,
  }) : apiClient = apiClient ?? AppServices.apiClient;

  HealthOverview? data;

  bool loading = false;

  String? errorMessage;

  Future<void> load() async {
    if (loading) {
      return;
    }

    loading = true;
    errorMessage = null;

    notifyListeners();

    try {
      final response =
          await apiClient.get<Map<String, dynamic>>(
        '/patients/me/health',
        dataParser: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          }

          if (json is Map) {
            return Map<String, dynamic>.from(json);
          }

          return <String, dynamic>{};
        },
      );

      final payload = response.data;

      if (payload == null || payload.isEmpty) {
        data = null;
        errorMessage =
            'Your health information is not available yet.';
      } else {
        data = HealthOverview.fromJson(payload);
        errorMessage = null;
      }
    } on ApiException catch (e) {
      data = null;

      errorMessage =
          e.message.isNotEmpty
              ? e.message
              : 'Unable to load your health information.';
    } catch (e) {
      data = null;

      errorMessage =
          'Unable to load your health information.';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    if (loading) {
      return;
    }

    await load();
  }

  HealthAppointment? get upcomingAppointment {
    final appointments =
        data?.appointments ??
        const <HealthAppointment>[];

    final eligible = appointments
        .where(
          (appointment) =>
              appointment.isEligibleUpcoming,
        )
        .toList();

    eligible.sort(
      (a, b) {
        final aDate =
            a.scheduledAt ??
            DateTime(9999);

        final bDate =
            b.scheduledAt ??
            DateTime(9999);

        return aDate.compareTo(bDate);
      },
    );

    if (eligible.isEmpty) {
      return null;
    }

    return eligible.first;
  }
}