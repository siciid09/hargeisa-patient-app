import 'package:flutter/material.dart';

import '../profile/app_services.dart';
import 'health_controller.dart';
import 'health_widgets.dart';

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() =>
      _HealthPageState();
}

class _HealthPageState
    extends State<HealthPage> {
  late final HealthController controller;

  @override
  void initState() {
    super.initState();

    controller = HealthController(
      apiClient: AppServices.apiClient,
    );

    controller.load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor:
              const Color(0xFFF7FAF8),
          body: CustomScrollView(
            physics:
                const BouncingScrollPhysics(),
            slivers: [
              HealthAppBar(
                onRefresh:
                    controller.loading
                        ? null
                        : controller.refresh,
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.fromLTRB(
                    18,
                    8,
                    18,
                    30,
                  ),
                  child: _buildBody(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody() {
    if (controller.loading &&
        controller.data == null) {
      return const HealthLoading();
    }

    if (controller.errorMessage != null &&
        controller.data == null) {
      return HealthErrorState(
        message:
            controller.errorMessage!,
        onRetry:
            controller.refresh,
      );
    }

    final health = controller.data;

    if (health == null) {
      return const HealthEmptyState(
        title: 'No health information',
        message:
            'Your health information is not available yet.',
      );
    }

    return HealthContent(
      data: health,
      upcomingAppointment:
          controller.upcomingAppointment,
      refreshing:
          controller.loading,
      onRefresh:
          controller.refresh,
    );
  }
}