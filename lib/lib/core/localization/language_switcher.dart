import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/localization_controller.dart';
import 'package:hargeisa_app/lib/core/localization/localization_provider.dart';


/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LANGUAGE SWITCHER
/// ============================================================
///
/// Can be used:
///
/// LanguageSwitcher()
///
/// or:
///
/// LanguageSwitcher(
///   compact: true,
/// )
///

class LanguageSwitcher
    extends StatelessWidget {
  final bool compact;

  const LanguageSwitcher({
    super.key,
    this.compact = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final controller =
        LocalizationProvider.watch(
      context,
    );

    if (compact) {
      return _CompactSwitcher(
        controller: controller,
      );
    }

    return _FullSwitcher(
      controller: controller,
    );
  }
}

/// ============================================================
/// COMPACT SWITCHER
/// ============================================================

class _CompactSwitcher
    extends StatelessWidget {
  final LocalizationController
      controller;

  const _CompactSwitcher({
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color: Colors.transparent,
      child: PopupMenuButton<String>(
        tooltip:
            controller.localization
                .t('profile.language'),

        initialValue:
            controller.languageCode,

        onSelected: (
          languageCode,
        ) async {
          await controller
              .changeLanguage(
            languageCode,
          );
        },

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
            17,
          ),
        ),

        itemBuilder: (
          context,
        ) {
          return controller
              .supportedLanguages
              .map(
                (language) {
                  final selected =
                      language.code ==
                          controller
                              .languageCode;

                  return PopupMenuItem<
                      String>(
                    value:
                        language.code,
                    child:
                        _LanguageMenuItem(
                      language:
                          language,
                      selected:
                          selected,
                    ),
                  );
                },
              )
              .toList();
        },

        child: Container(
          height: 45,
          padding:
              const EdgeInsets.symmetric(
            horizontal: 12,
          ),
          decoration: BoxDecoration(
            color: const Color(
              0xFFEAF7EF,
            ),
            borderRadius:
                BorderRadius.circular(
              14,
            ),
          ),
          child: Row(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              const Icon(
                Icons.language_rounded,
                color:
                    Color(0xFF007A38),
                size: 20,
              ),
              const SizedBox(
                width: 6,
              ),
              Text(
                controller
                    .languageCode
                    .toUpperCase(),
                style:
                    const TextStyle(
                  color:
                      Color(0xFF007A38),
                  fontSize: 10,
                  fontWeight:
                      FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================
/// FULL SWITCHER
/// ============================================================

class _FullSwitcher
    extends StatelessWidget {
  final LocalizationController
      controller;

  const _FullSwitcher({
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: () {
        showModalBottomSheet<void>(
          context: context,
          backgroundColor:
              Colors.white,
          showDragHandle: true,
          shape:
              const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),
          builder: (
            context,
          ) {
            return _LanguageBottomSheet(
              controller:
                  controller,
            );
          },
        );
      },
      borderRadius:
          BorderRadius.circular(
        18,
      ),
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.all(
          14,
        ),
        decoration:
            BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            18,
          ),
          border: Border.all(
            color: Colors.black
                .withValues(
              alpha: 0.04,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration:
                  BoxDecoration(
                color: const Color(
                  0xFFEAF7EF,
                ),
                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),
              child: const Icon(
                Icons.language_rounded,
                color:
                    Color(0xFF009E49),
                size: 22,
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.localization
                        .t('profile.language'),
                    style:
                        const TextStyle(
                      color:
                          Color(0xFF17212A),
                      fontSize: 12,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    controller
                        .nativeLanguageName,
                    style:
                        const TextStyle(
                      color:
                          Color(0xFF687780),
                      fontSize: 9.5,
                      fontWeight:
                          FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color:
                  Color(0xFF687780),
              size: 21,
            ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================
/// BOTTOM SHEET
/// ============================================================

class _LanguageBottomSheet
    extends StatelessWidget {
  final LocalizationController
      controller;

  const _LanguageBottomSheet({
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SafeArea(
      child: Padding(
        padding:
            const EdgeInsets.fromLTRB(
          18,
          0,
          18,
          25,
        ),
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose Language',
              style: TextStyle(
                color:
                    Color(0xFF17212A),
                fontSize: 20,
                fontWeight:
                    FontWeight.w900,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            const Text(
              'Select your preferred language.',
              style: TextStyle(
                color:
                    Color(0xFF687780),
                fontSize: 10.5,
              ),
            ),
            const SizedBox(
              height: 17,
            ),
            ...controller
                .supportedLanguages
                .map(
                  (language) {
                    return Padding(
                      padding:
                          const EdgeInsets.only(
                        bottom: 8,
                      ),
                      child:
                          _LanguageOption(
                        language:
                            language,
                        selected:
                            language.code ==
                                controller
                                    .languageCode,
                        onTap: () async {
                          await controller
                              .changeLanguage(
                            language.code,
                          );

                          if (context
                              .mounted) {
                            Navigator.pop(
                              context,
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================
/// LANGUAGE OPTION
/// ============================================================

class _LanguageOption
    extends StatelessWidget {
  final SupportedLanguage language;
  final bool selected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius:
          BorderRadius.circular(
        17,
      ),
      child: Container(
        padding:
            const EdgeInsets.all(
          13,
        ),
        decoration:
            BoxDecoration(
          color: selected
              ? const Color(
                  0xFFEAF7EF,
                )
              : const Color(
                  0xFFF8FAF9,
                ),
          borderRadius:
              BorderRadius.circular(
            17,
          ),
          border: Border.all(
            color: selected
                ? const Color(
                    0xFF009E49,
                  ).withValues(
                    alpha: 0.18,
                  )
                : Colors.black
                    .withValues(
                    alpha: 0.035,
                  ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration:
                  const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              alignment:
                  Alignment.center,
              child: Text(
                language.code
                    .toUpperCase(),
                style:
                    TextStyle(
                  color: selected
                      ? const Color(
                          0xFF009E49,
                        )
                      : const Color(
                          0xFF687780,
                        ),
                  fontSize: 10,
                  fontWeight:
                      FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    language.name,
                    style:
                        const TextStyle(
                      color:
                          Color(0xFF17212A),
                      fontSize: 12,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Text(
                    language.nativeName,
                    textDirection:
                        language.isRtl
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                    style:
                        const TextStyle(
                      color:
                          Color(0xFF687780),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              const Icon(
                Icons
                    .check_circle_rounded,
                color:
                    Color(0xFF009E49),
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================
/// POPUP ITEM
/// ============================================================

class _LanguageMenuItem
    extends StatelessWidget {
  final SupportedLanguage language;
  final bool selected;

  const _LanguageMenuItem({
    required this.language,
    required this.selected,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            language.nativeName,
            textDirection:
                language.isRtl
                    ? TextDirection.rtl
                    : TextDirection.ltr,
            style: TextStyle(
              color: selected
                  ? const Color(
                      0xFF009E49,
                    )
                  : const Color(
                      0xFF17212A,
                    ),
              fontSize: 11,
              fontWeight: selected
                  ? FontWeight.w800
                  : FontWeight.w600,
            ),
          ),
        ),
        if (selected)
          const Icon(
            Icons.check_rounded,
            color:
                Color(0xFF009E49),
            size: 17,
          ),
      ],
    );
  }
}