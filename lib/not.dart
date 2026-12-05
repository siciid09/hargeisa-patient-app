import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() =>
      _NotificationsPageState();
}

class _NotificationsPageState
    extends State<NotificationsPage> {
  static const Color green = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color lightGreen = Color(0xFFEAF7EF);

  static const Color red = Color(0xFFD71920);
  static const Color darkRed = Color(0xFFB8141A);

  static const Color blue = Color(0xFF416FD8);
  static const Color purple = Color(0xFF7658D8);
  static const Color orange = Color(0xFFE57A19);

  static const Color darkText = Color(0xFF17212A);
  static const Color secondaryText = Color(0xFF687780);
  static const Color background = Color(0xFFF7FAF8);

  int selectedTab = 0;

  final List<String> tabs = [
    'All',
    'Appointments',
    'Health',
    'Hospital',
  ];

  final List<_NotificationItem> notifications = [
    _NotificationItem(
      id: '1',
      type: _NotificationType.appointment,
      title: 'Appointment Confirmed',
      message:
          'Your appointment with Dr. Ahmed Mohamed is confirmed.',
      time: '10 min ago',
      date: 'Today',
      unread: true,
      icon: Icons.calendar_month_rounded,
      color: green,
      background: lightGreen,
      actionText: 'View Appointment',
    ),
    _NotificationItem(
      id: '2',
      type: _NotificationType.health,
      title: 'Lab Result Available',
      message:
          'Your Complete Blood Count result is now available.',
      time: '45 min ago',
      date: 'Today',
      unread: true,
      icon: Icons.science_rounded,
      color: blue,
      background: const Color(0xFFEEF4FF),
      actionText: 'View Result',
    ),
    _NotificationItem(
      id: '3',
      type: _NotificationType.health,
      title: 'Prescription Updated',
      message:
          'A new prescription has been added to your health record.',
      time: '2 hours ago',
      date: 'Today',
      unread: true,
      icon: Icons.medication_rounded,
      color: purple,
      background: const Color(0xFFF2EEFF),
      actionText: 'View Prescription',
    ),
    _NotificationItem(
      id: '4',
      type: _NotificationType.hospital,
      title: 'Hospital Announcement',
      message:
          'Hargeisa Group Hospital has expanded its emergency services.',
      time: '5 hours ago',
      date: 'Today',
      unread: false,
      icon: Icons.local_hospital_rounded,
      color: green,
      background: lightGreen,
      actionText: 'Read More',
    ),
    _NotificationItem(
      id: '5',
      type: _NotificationType.appointment,
      title: 'Appointment Reminder',
      message:
          'Your appointment with Dr. Hodan Ali is tomorrow at 9:30 AM.',
      time: 'Yesterday',
      date: 'Yesterday',
      unread: false,
      icon: Icons.notifications_active_rounded,
      color: orange,
      background: const Color(0xFFFFF4E8),
      actionText: 'View Appointment',
    ),
    _NotificationItem(
      id: '6',
      type: _NotificationType.health,
      title: 'Medical Record Updated',
      message:
          'Your medical record was updated after your recent visit.',
      time: 'Yesterday',
      date: 'Yesterday',
      unread: false,
      icon: Icons.description_rounded,
      color: blue,
      background: const Color(0xFFEEF4FF),
      actionText: 'View Record',
    ),
    _NotificationItem(
      id: '7',
      type: _NotificationType.hospital,
      title: 'Health & Wellness',
      message:
          'Read our latest health guidance and community updates.',
      time: '2 days ago',
      date: '08 Sep 2026',
      unread: false,
      icon: Icons.health_and_safety_rounded,
      color: green,
      background: lightGreen,
      actionText: 'Read Article',
    ),
    _NotificationItem(
      id: '8',
      type: _NotificationType.hospital,
      title: 'Service Update',
      message:
          'Maternity services are available 24/7 for emergency care.',
      time: '4 days ago',
      date: '06 Sep 2026',
      unread: false,
      icon: Icons.info_outline_rounded,
      color: purple,
      background: const Color(0xFFF2EEFF),
      actionText: 'View Details',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredNotifications();

    return Scaffold(
      backgroundColor: background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                18,
                8,
                18,
                30,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildSummaryHeader(),
                  const SizedBox(height: 18),
                  _buildTabs(),
                  const SizedBox(height: 17),

                  if (filtered.isEmpty)
                    _buildEmptyState()
                  else
                    _buildNotificationSections(
                      filtered,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // APP BAR
  // ============================================================

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      titleSpacing: 18,
      title: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              'asset/logo/image.png',
              fit: BoxFit.contain,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return const Icon(
                  Icons.local_hospital_rounded,
                  color: green,
                  size: 27,
                );
              },
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Notifications',
            style: TextStyle(
              color: darkText,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _showNotificationOptions,
              borderRadius:
                  BorderRadius.circular(15),
              child: Ink(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: lightGreen,
                  borderRadius:
                      BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.more_horiz_rounded,
                  color: darkGreen,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // SUMMARY HEADER
  // ============================================================

  Widget _buildSummaryHeader() {
    final unreadCount =
        notifications.where((n) => n.unread).length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            darkGreen,
            green,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: green.withValues(alpha: 0.17),
            blurRadius: 23,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 53,
            height: 53,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stay up to date',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  unreadCount == 0
                      ? 'You are all caught up.'
                      : 'You have $unreadCount unread notifications.',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (unreadCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Text(
                '$unreadCount NEW',
                style: const TextStyle(
                  color: green,
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ============================================================
  // TABS
  // ============================================================

  Widget _buildTabs() {
    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4F1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          for (int i = 0; i < tabs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTab = i;
                  });
                },
                child: AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 180),
                  decoration: BoxDecoration(
                    color: selectedTab == i
                        ? Colors.white
                        : Colors.transparent,
                    borderRadius:
                        BorderRadius.circular(12),
                    boxShadow:
                        selectedTab == i
                            ? [
                                BoxShadow(
                                  color: Colors.black
                                      .withValues(
                                    alpha: 0.05,
                                  ),
                                  blurRadius: 7,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[i],
                    style: TextStyle(
                      color: selectedTab == i
                          ? darkGreen
                          : secondaryText,
                      fontSize: 9.5,
                      fontWeight: selectedTab == i
                          ? FontWeight.w900
                          : FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTIONS
  // ============================================================

  Widget _buildNotificationSections(
    List<_NotificationItem> items,
  ) {
    final grouped = <String, List<_NotificationItem>>{};

    for (final item in items) {
      grouped.putIfAbsent(
        item.date,
        () => [],
      );
      grouped[item.date]!.add(item);
    }

    final sections = grouped.entries.toList();

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        for (final section in sections) ...[
          _sectionLabel(section.key),
          const SizedBox(height: 9),
          ...section.value.map(
            (item) => Padding(
              padding: const EdgeInsets.only(
                bottom: 10,
              ),
              child: _notificationCard(item),
            ),
          ),
          const SizedBox(height: 7),
        ],
      ],
    );
  }

  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: darkText,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Divider(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // NOTIFICATION CARD
  // ============================================================

  Widget _notificationCard(
    _NotificationItem item,
  ) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(
          right: 20,
        ),
        decoration: BoxDecoration(
          color: red,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.white,
          size: 24,
        ),
      ),
      onDismissed: (_) {
        setState(() {
          notifications.removeWhere(
            (n) => n.id == item.id,
          );
        });
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openNotification(item),
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: item.unread
                  ? Colors.white
                  : const Color(0xFFFCFDFC),
              borderRadius:
                  BorderRadius.circular(20),
              border: Border.all(
                color: item.unread
                    ? green.withValues(alpha: 0.09)
                    : Colors.black
                        .withValues(alpha: 0.035),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha:
                        item.unread ? 0.035 : 0.018,
                  ),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 49,
                      height: 49,
                      decoration: BoxDecoration(
                        color: item.background,
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.color,
                        size: 23,
                      ),
                    ),
                    if (item.unread)
                      Positioned(
                        top: -3,
                        right: -3,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: red,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(width: 11),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              maxLines: 2,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                color: darkText,
                                fontSize: 11.5,
                                height: 1.15,
                                fontWeight: item.unread
                                    ? FontWeight.w900
                                    : FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            item.time,
                            style: TextStyle(
                              color: item.unread
                                  ? green
                                  : secondaryText,
                              fontSize: 8,
                              fontWeight: item.unread
                                  ? FontWeight.w800
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      Text(
                        item.message,
                        maxLines: 2,
                        overflow:
                            TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: secondaryText,
                          fontSize: 9.2,
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Row(
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: item.background,
                              borderRadius:
                                  BorderRadius.circular(
                                8,
                              ),
                            ),
                            child: Text(
                              _typeLabel(item.type),
                              style: TextStyle(
                                color: item.color,
                                fontSize: 7.5,
                                fontWeight:
                                    FontWeight.w800,
                              ),
                            ),
                          ),

                          const Spacer(),

                          if (item.actionText != null)
                            Row(
                              children: [
                                Text(
                                  item.actionText!,
                                  style:
                                      const TextStyle(
                                    color: green,
                                    fontSize: 8,
                                    fontWeight:
                                        FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                const Icon(
                                  Icons
                                      .arrow_forward_rounded,
                                  color: green,
                                  size: 13,
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _typeLabel(
    _NotificationType type,
  ) {
    switch (type) {
      case _NotificationType.appointment:
        return 'APPOINTMENT';
      case _NotificationType.health:
        return 'HEALTH';
      case _NotificationType.hospital:
        return 'HOSPITAL';
    }
  }

  // ============================================================
  // EMPTY
  // ============================================================

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(
          top: 60,
          bottom: 60,
        ),
        child: Column(
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: lightGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_off_outlined,
                color: green,
                size: 40,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No notifications here',
              style: TextStyle(
                color: darkText,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'New hospital and health updates will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: secondaryText,
                fontSize: 10.5,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // FILTERING
  // ============================================================

  List<_NotificationItem> _filteredNotifications() {
    if (selectedTab == 0) {
      return notifications;
    }

    final selectedType =
        switch (selectedTab) {
      1 => _NotificationType.appointment,
      2 => _NotificationType.health,
      _ => _NotificationType.hospital,
    };

    return notifications
        .where((n) => n.type == selectedType)
        .toList();
  }

  // ============================================================
  // OPEN
  // ============================================================

  void _openNotification(
    _NotificationItem item,
  ) {
    setState(() {
      final index = notifications.indexWhere(
        (n) => n.id == item.id,
      );

      if (index >= 0) {
        notifications[index] =
            notifications[index].copyWith(
          unread: false,
        );
      }
    });

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              3,
              20,
              25,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 53,
                      height: 53,
                      decoration: BoxDecoration(
                        color: item.background,
                        borderRadius:
                            BorderRadius.circular(16),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.color,
                        size: 27,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style:
                                const TextStyle(
                              color: darkText,
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.time,
                            style:
                                const TextStyle(
                              color: secondaryText,
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  item.message,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 20),

                if (item.actionText != null)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _showMessage(
                          item.actionText!,
                        );
                      },
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor:
                            Colors.white,
                        elevation: 0,
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            14,
                          ),
                        ),
                      ),
                      child: Text(
                        item.actionText!,
                        style:
                            const TextStyle(
                          fontSize: 11,
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  // OPTIONS
  // ============================================================

  void _showNotificationOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              18,
              2,
              18,
              25,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notification Options',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 15),

                _optionTile(
                  Icons.done_all_rounded,
                  'Mark all as read',
                  'Clear all unread notifications',
                  green,
                  () {
                    Navigator.pop(context);

                    setState(() {
                      for (int i = 0;
                          i < notifications.length;
                          i++) {
                        notifications[i] =
                            notifications[i]
                                .copyWith(
                          unread: false,
                        );
                      }
                    });
                  },
                ),

                const SizedBox(height: 8),

                _optionTile(
                  Icons.delete_sweep_outlined,
                  'Clear notifications',
                  'Remove all notifications',
                  red,
                  () {
                    Navigator.pop(context);
                    _confirmClearAll();
                  },
                ),

                const SizedBox(height: 8),

                _optionTile(
                  Icons.settings_outlined,
                  'Notification settings',
                  'Manage notification preferences',
                  purple,
                  () {
                    Navigator.pop(context);
                    _showMessage(
                      'Notification settings',
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _optionTile(
    IconData icon,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 21,
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: secondaryText,
                      fontSize: 8.5,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: secondaryText,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _confirmClearAll() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Clear all notifications?',
            style: TextStyle(
              color: darkText,
              fontWeight: FontWeight.w900,
            ),
          ),
          content: const Text(
            'This will remove all notifications from this device.',
            style: TextStyle(
              color: secondaryText,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: darkText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  notifications.clear();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text(
                'Clear All',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration:
              const Duration(milliseconds: 1300),
        ),
      );
  }
}

// ================================================================
// MODEL
// ================================================================

enum _NotificationType {
  appointment,
  health,
  hospital,
}

class _NotificationItem {
  final String id;
  final _NotificationType type;
  final String title;
  final String message;
  final String time;
  final String date;
  final bool unread;
  final IconData icon;
  final Color color;
  final Color background;
  final String? actionText;

  const _NotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    required this.date,
    required this.unread,
    required this.icon,
    required this.color,
    required this.background,
    this.actionText,
  });

  _NotificationItem copyWith({
    bool? unread,
  }) {
    return _NotificationItem(
      id: id,
      type: type,
      title: title,
      message: message,
      time: time,
      date: date,
      unread: unread ?? this.unread,
      icon: icon,
      color: color,
      background: background,
      actionText: actionText,
    );
  }
}