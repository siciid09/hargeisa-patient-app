import 'package:flutter/material.dart';
//import 'package:hargeisa_app/app_services.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/widgets/loading_view.dart';
import 'package:hargeisa_app/profile/app_services.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

import 'package:hargeisa_app/patient/patient_screens.dart';

import 'appointments_controller.dart';
import 'appointments_models.dart';
import 'appointments_widgets.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// APPOINTMENTS PAGE
/// ============================================================

class AppointmentsPage extends StatefulWidget {
  final ApiClient? apiClient;
  final AuthService? authService;

  final VoidCallback? onLogin;
  final VoidCallback? onRegister;
  
  final bool autoOpenBooking;

  const AppointmentsPage({
    super.key,
    this.apiClient,
    this.authService,
    this.onLogin,
    this.onRegister,
    this.autoOpenBooking = false,
  });

  @override
  State<AppointmentsPage> createState() => AppointmentsPageState();
}

class AppointmentsPageState extends State<AppointmentsPage>
    with SingleTickerProviderStateMixin {
  late final AppointmentsController _controller;
  late final TabController _tabController;

  @override 
  void initState() {
    super.initState();

    final apiClient = widget.apiClient ?? AppServices.apiClient;
    
    final authService = widget.authService ?? AppServices.authService;

    _controller = AppointmentsController(
      apiClient: apiClient,
      authService: authService,
    );

    _tabController = TabController(
      length: 3,
      vsync: this,
    );

    _controller.addListener(_onChanged);
    _initialize();

    // Automatically open the booking sheet if requested by navigation
    if (widget.autoOpenBooking) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            _openBooking();
          }
        });
      });
    }
  }

  Future<void> _initialize() async {
    await _controller.initialize();
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.isLoading &&
        _controller.upcoming.isEmpty &&
        _controller.past.isEmpty &&
        _controller.cancelled.isEmpty) {
      return const LoadingView(
        fullScreen: true,
        message: 'Loading appointments...',
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              toolbarHeight: 72,
              flexibleSpace: AppointmentHeader(
                onSearch: _showSearch,
              ),
            ),
          ];
        },
        body: Column(
          children: [
            AppointmentOverview(
              upcoming: _controller.upcomingCount,
              completed: _controller.pastCount,
              cancelled: _controller.cancelledCount,
            ),
            AppointmentTabs(
              controller: _tabController,
            ),
            if (_controller.errorMessage != null) _buildErrorStrip(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _appointmentList(
                    _controller.upcoming,
                    upcoming: true,
                  ),
                  _appointmentList(
                    _controller.past,
                    upcoming: false,
                  ),
                  _appointmentList(
                    _controller.cancelled,
                    upcoming: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingButton(),
    );
  }

  Widget _buildErrorStrip() {
    return Material(
      color: AppColors.lightRed,
      child: InkWell(
        onTap: _controller.refresh,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          child: Row(
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                color: AppColors.emergencyRed,
                size: 17,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _controller.errorMessage ?? 'Unable to refresh.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.captionMedium.copyWith(
                    color: AppColors.darkRed,
                  ),
                ),
              ),
              const Icon(
                Icons.refresh_rounded,
                color: AppColors.emergencyRed,
                size: 17,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appointmentList(
    List<Appointment> appointments, {
    required bool upcoming,
  }) {
    if (_controller.notLinked) {
      return ListView(
        children: [
          NotLinkedCard(
            onLink: () async {
              final linked = await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => LinkRecordPage(apiClient: AppServices.apiClient)),
              );
              if (linked == true) await _controller.load();
            },
          ),
        ],
      );
    }

    if (appointments.isEmpty) {
      return AppointmentEmptyView(
        title: upcoming
            ? context.l10n.t('appointments.noUpcoming')
            : context.l10n.t(
                'appointments.noAppointments',
                fallback: 'Nothing here yet',
              ),
        message: context.l10n.t(
          'appointments.yourAppointmentsAppearHere',
          fallback: 'Your appointments will appear here.',
        ),
        onBook: _openBooking,
      );
    }

    return RefreshIndicator(
      color: AppColors.primaryGreen,
      onRefresh: _controller.refresh,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(18, 17, 18, 115),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final appointment = appointments[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: AppointmentCard(
              appointment: appointment,
              upcomingTab: upcoming,
              onDetails: () => _showDetails(appointment),
              onReschedule: () => _openReschedule(appointment),
              onCancel: () => _confirmCancel(appointment),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFloatingButton() {
    return FloatingActionButton.extended(
      onPressed: _openBooking,
      backgroundColor: AppColors.primaryGreen,
      foregroundColor: Colors.white,
      elevation: 8,
      icon: const Icon(Icons.add_rounded, size: 20),
      label: Text(
        context.l10n.bookAppointment,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  void _showSearch() {
    showSearch(
      context: context,
      delegate: AppointmentSearchDelegate(
        appointments: [
          ..._controller.upcoming,
          ..._controller.past,
          ..._controller.cancelled,
        ],
      ),
    );
  }

  void _showDetails(Appointment appointment) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 5, 20, 25),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _largeDoctorImage(appointment.doctorImage),
                  const SizedBox(height: 13),
                  Text(
                    appointment.doctorName,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headingLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appointment.specialty,
                    style: AppTextStyles.bodySmallSecondary,
                  ),
                  const SizedBox(height: 19),
                  _detailItem(
                    Icons.calendar_today_outlined,
                    context.l10n.t('common.date', fallback: 'Date'),
                    appointment.date,
                  ),
                  _detailItem(
                    Icons.access_time_rounded,
                    context.l10n.t('common.time', fallback: 'Time'),
                    appointment.time,
                  ),
                  _detailItem(
                    Icons.location_on_outlined,
                    context.l10n.t('common.location', fallback: 'Location'),
                    appointment.location,
                  ),
                  if (appointment.room != null)
                    _detailItem(
                      Icons.meeting_room_outlined,
                      context.l10n.t('healthcare.room', fallback: 'Room'),
                      appointment.room!,
                    ),
                  _detailItem(
                    Icons.medical_services_outlined,
                    context.l10n.appointmentType,
                    appointment.type.displayValue,
                  ),
                  if (appointment.duration != null)
                    _detailItem(
                      Icons.timelapse_rounded,
                      context.l10n.t('health.duration', fallback: 'Duration'),
                      appointment.duration!,
                    ),
                  if (appointment.reason != null)
                    _detailItem(
                      Icons.info_outline_rounded,
                      context.l10n.reasonForVisit,
                      appointment.reason!,
                    ),
                  _detailItem(
                    Icons.verified_rounded,
                    context.l10n.status,
                    appointment.waitingForReception
                        ? context.l10n.t('appointments.waitingForReception')
                        : context.l10n.t('appointments.${_statusKey(appointment.status)}'),
                  ),
                  // The hospital's note when it cancelled (for example: not confirmed in time, choose another time).
                  if (appointment.status == AppointmentStatus.cancelled && appointment.cancellationReason != null)
                    _detailItem(
                      Icons.info_outline_rounded,
                      context.l10n.t('appointments.cancellationNote'),
                      appointment.cancellationReason!,
                    ),
                  if (appointment.reference != null)
                    _detailItem(
                      Icons.confirmation_number_outlined,
                      context.l10n.t('appointments.reference'),
                      appointment.reference!,
                    ),
                  if (appointment.status != AppointmentStatus.cancelled &&
                      appointment.status != AppointmentStatus.completed) ...[
                    const SizedBox(height: 9),
                    Text(
                      appointment.canCancel
                          ? '${context.l10n.t('appointments.cancelUntil')} ${context.l10n.t('appointments.rescheduleHowTo')}'
                          : context.l10n.t('appointments.cannotCancelNow'),
                      style: const TextStyle(color: Color(0xFF687780)),
                    ),
                  ],
                  if (appointment.canCancel) ...[
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Expanded(
                          child: _sheetButton(
                            label: context.l10n.cancel,
                            danger: true,
                            onTap: () {
                              Navigator.pop(sheetContext);
                              _confirmCancel(appointment);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static String _statusKey(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.confirmed:
        return 'confirmed';
      case AppointmentStatus.pending:
        return 'pending';
      case AppointmentStatus.completed:
        return 'completed';
      case AppointmentStatus.cancelled:
        return 'cancelled';
      case AppointmentStatus.rescheduled:
        return 'rescheduled';
      case AppointmentStatus.noShow:
        return 'noShow';
      case AppointmentStatus.unknown:
        return 'unknown';
    }
  }

  Future<void> _openReschedule(Appointment appointment) async {
    DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
    String? selectedTime;

    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.reschedule,
                      style: AppTextStyles.headingMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      appointment.doctorName,
                      style: AppTextStyles.bodySmallSecondary,
                    ),
                    const SizedBox(height: 17),
                    const Text(
                      'Choose a Date',
                      style: AppTextStyles.titleSmall,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 80,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final date = DateTime.now().add(Duration(days: index + 1));
                          final selected = selectedDate.year == date.year &&
                              selectedDate.month == date.month &&
                              selectedDate.day == date.day;

                          return InkWell(
                            onTap: () {
                              setModalState(() {
                                selectedDate = date;
                                selectedTime = null;
                              });
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: 68,
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.primaryGreen
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected
                                      ? AppColors.primaryGreen
                                      : AppColors.border,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _weekday(date),
                                    style: TextStyle(
                                      color: selected
                                          ? Colors.white70
                                          : AppColors.textSecondary,
                                      fontSize: 7,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${date.day}',
                                    style: TextStyle(
                                      color: selected
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 17),
                    const Text(
                      'Available Time',
                      style: AppTextStyles.titleSmall,
                    ),
                    const SizedBox(height: 9),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: [
                        '09:00 AM',
                        '09:30 AM',
                        '10:00 AM',
                        '10:30 AM',
                        '11:00 AM',
                        '02:00 PM',
                        '02:30 PM',
                        '03:00 PM',
                      ].map((time) {
                        final selected = selectedTime == time;
                        return InkWell(
                          onTap: () {
                            setModalState(() {
                              selectedTime = time;
                            });
                          },
                          borderRadius: BorderRadius.circular(11),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.primaryGreen
                                  : AppColors.backgroundSoft,
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Text(
                              time,
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppColors.textPrimary,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: selectedTime == null
                            ? null
                            : () {
                                Navigator.pop(sheetContext, {
                                  'date': selectedDate,
                                  'time': selectedTime,
                                });
                              },
                        child: Text(context.l10n.confirm),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result == null || !mounted) return;

    final success = await _controller.rescheduleAppointment(
      appointment: appointment,
      date: result['date'] as DateTime,
      time: result['time'] as String,
    );

    if (!mounted) return;

    _showMessage(
      success
          ? context.l10n.t('appointments.appointmentRescheduled')
          : context.l10n.t('errors.somethingWentWrong'),
    );
  }

  void _confirmCancel(Appointment appointment) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.l10n.cancelAppointment),
          content: Text(
            context.l10n.t(
              'appointments.areYouSureCancel',
              params: {'doctor': appointment.doctorName},
              fallback: 'Are you sure you want to cancel this appointment?',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.l10n.t(
                  'appointments.keepAppointment',
                  fallback: 'Keep Appointment',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                final success =
                    await _controller.cancelAppointment(appointment);

                if (!mounted) return;

                _showMessage(
                  success
                      ? context.l10n.t('appointments.appointmentCancelled')
                      : context.l10n.t('errors.somethingWentWrong'),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.emergencyRed,
              ),
              child: Text(context.l10n.cancel),
            ),
          ],
        );
      },
    );
  }

  // Public method so the nav.dart file can trigger it!
  void openBookingSheet() {
    _openBooking();
  }

  void _openBooking() {
    if (!_controller.isAuthenticated) {
      _showAuthRequired();
      return;
    }

    _controller.resetBooking();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return _BookingSheet(
          controller: _controller,
          onCompleted: (appointment) {
            Navigator.pop(context);
            showDialog<void>(
              context: this.context,
              builder: (_) => AppointmentSuccessDialog(
                appointment: appointment,
              ),
            );
          },
        );
      },
    );
  }

  void _showAuthRequired() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (modalContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppointmentAuthCard(
                  onLogin: () {
                    Navigator.pop(modalContext);
                    if (widget.onLogin != null) {
                      widget.onLogin!();
                    } else {
                      Navigator.of(context, rootNavigator: true).pushNamed('/auth');
                    }
                  },
                  onRegister: () {
                    Navigator.pop(modalContext);
                    if (widget.onRegister != null) {
                      widget.onRegister!();
                    } else {
                      Navigator.of(context, rootNavigator: true).pushNamed('/auth');
                    }
                  },
                ),
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(modalContext),
                    child: Text(context.l10n.cancel),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _largeDoctorImage(String? url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(23),
      child: url != null
          ? Image.network(
              url,
              width: 100,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  _largePlaceholder(),
            )
          : _largePlaceholder(),
    );
  }

  Widget _largePlaceholder() {
    return Container(
      width: 100,
      height: 110,
      color: AppColors.lightGreen,
      child: const Icon(
        Icons.person_rounded,
        color: AppColors.primaryGreen,
        size: 52,
      ),
    );
  }

  Widget _detailItem(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryGreen,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.captionSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sheetButton({
    required String label,
    required bool danger,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor:
            danger ? AppColors.lightRed : AppColors.primaryGreen,
        foregroundColor:
            danger ? AppColors.emergencyRed : Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 13),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  String _weekday(DateTime date) {
    const values = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return values[date.weekday - 1];
  }
}

/// ============================================================
/// BOOKING SHEET
/// ============================================================

class _BookingSheet extends StatefulWidget {
  final AppointmentsController controller;
  final ValueChanged<Appointment?> onCompleted;

  const _BookingSheet({
    required this.controller,
    required this.onCompleted,
  });

  @override
  State<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<_BookingSheet> {
  int _step = 0;
  Appointment? _result;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
    widget.controller.loadDepartments();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.88,
      child: Column(
        children: [
          BookingProgress(step: _step),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: _stepWidget(),
            ),
          ),
          _bottomBar(),
        ],
      ),
    );
  }

  Widget _stepWidget() {
    final booking = widget.controller.booking;

    switch (_step) {
      case 0:
        return DepartmentSelection(
          key: const ValueKey('department'),
          departments: widget.controller.departments,
          selectedId: booking.departmentId,
          onSelected: _selectDepartment,
        );

      case 1:
        return DoctorSelection(
          key: const ValueKey('doctor'),
          doctors: widget.controller.doctors,
          selectedId: booking.doctorId,
          loading: widget.controller.isLoadingDoctors,
          onSelected: _selectDoctor,
        );

      case 2:
        return DateTimeSelection(
          key: const ValueKey('date-time'),
          selectedDate: booking.date,
          selectedTime: booking.time,
          availableTimes: widget.controller.availableTimes,
          loadingTimes: widget.controller.isLoadingTimes,
          onDateSelected: _selectDate,
          onTimeSelected: _selectTime,
        );

      case 3:
        return AppointmentDetailsForm(
          key: const ValueKey('details'),
          type: booking.type,
          reason: booking.reason,
          onTypeChanged: (type) {
            booking.type = type;
            setState(() {});
          },
          onReasonChanged: (reason) {
            booking.reason = reason;
          },
        );

      default:
        return AppointmentConfirmation(
          key: const ValueKey('confirmation'),
          booking: booking,
        );
    }
  }

  void _selectDepartment(AppointmentDepartmentOption department) async {
    final booking = widget.controller.booking;

    booking.departmentId = department.id;
    booking.departmentName = department.name;
    booking.doctorId = null;
    booking.doctorName = null;

    await widget.controller.loadDoctors(department.id);

    if (mounted) {
      setState(() {});
    }
  }

  void _selectDoctor(AppointmentDoctorOption doctor) async {
    final booking = widget.controller.booking;

    booking.doctorId = doctor.id;
    booking.doctorName = doctor.name;

    if (booking.date != null) {
      await widget.controller.loadAvailableTimes(
        doctor.id,
        booking.date!,
      );
    }

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _selectDate(DateTime date) async {
    final booking = widget.controller.booking;

    booking.date = date;
    booking.time = null;

    if (booking.doctorId != null) {
      await widget.controller.loadAvailableTimes(
        booking.doctorId!,
        date,
      );
    }

    if (mounted) {
      setState(() {});
    }
  }

  void _selectTime(String time) {
    widget.controller.booking.time = time;
    setState(() {});
  }

  Widget _bottomBar() {
    final l10n = context.l10n;
    final error = widget.controller.bookingError;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 11, 18, 18),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          if (error != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 9),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.lightRed,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    color: AppColors.emergencyRed,
                    size: 16,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      error,
                      style: AppTextStyles.captionSmall.copyWith(
                        color: AppColors.emergencyRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              if (_step > 0) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      widget.controller.clearMessages();
                      setState(() => _step--);
                    },
                    child: Text(l10n.back),
                  ),
                ),
                const SizedBox(width: 9),
              ],
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: widget.controller.isBooking ? null : _continue,
                  child: widget.controller.isBooking
                      ? const SizedBox(
                          width: 19,
                          height: 19,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          _step == 4
                              ? l10n.confirmAppointment
                              : l10n.continueText,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _continue() async {
    final booking = widget.controller.booking;
    widget.controller.clearMessages();

    if (_step == 0) {
      if (booking.departmentId == null || booking.departmentId!.isEmpty) {
        _setError(context.l10n.t('validation.selectDepartment'));
        return;
      }
    }

    if (_step == 1) {
      if (booking.doctorId == null || booking.doctorId!.isEmpty) {
        _setError(context.l10n.t('validation.selectDoctor'));
        return;
      }
    }

    if (_step == 2) {
      if (booking.date == null) {
        _setError(context.l10n.t('validation.selectDate'));
        return;
      }

      if (booking.time == null || booking.time!.isEmpty) {
        _setError(context.l10n.t('validation.selectTime'));
        return;
      }
    }

    if (_step < 4) {
      setState(() => _step++);
      return;
    }

    final appointment = await widget.controller.bookAppointment();

    if (!mounted) return;

    if (appointment != null || widget.controller.successMessage != null) {
      _result = appointment;
      widget.onCompleted(_result);
    }
  }

  void _setError(String value) {
    setState(() {});
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(value),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}

/// ============================================================
/// SEARCH
/// ============================================================

class AppointmentSearchDelegate extends SearchDelegate<Appointment?> {
  final List<Appointment> appointments;

  AppointmentSearchDelegate({
    required this.appointments,
  });

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () => query = '',
          icon: const Icon(Icons.clear_rounded),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back_rounded),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _results();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _results();
  }

  Widget _results() {
    final q = query.trim().toLowerCase();

    final filtered = appointments.where((appointment) {
      if (q.isEmpty) return true;
      return appointment.doctorName.toLowerCase().contains(q) ||
          appointment.specialty.toLowerCase().contains(q) ||
          appointment.department.toLowerCase().contains(q) ||
          appointment.date.toLowerCase().contains(q);
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Text(
          'No appointments found.',
          style: AppTextStyles.bodyMediumSecondary,
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(18),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const SizedBox(height: 9),
      itemBuilder: (context, index) {
        final appointment = filtered[index];

        return ListTile(
          tileColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
          leading: const CircleAvatar(
            backgroundColor: AppColors.lightGreen,
            child: Icon(
              Icons.calendar_month_rounded,
              color: AppColors.primaryGreen,
            ),
          ),
          title: Text(
            appointment.doctorName,
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            '${appointment.date} • ${appointment.time}',
            style: AppTextStyles.bodySmallSecondary,
          ),
          onTap: () => close(context, appointment),
        );
      },
    );
  }
}
