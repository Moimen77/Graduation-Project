import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../../shared/widgets/app_choice_chip.dart';
import '../../../shared/widgets/app_greeting_header.dart';
import '../controllers/home_controller.dart';
import '../model/communication_mode.dart';
import '../model/home_need.dart';
import '../widgets/need_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.xs,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppGreetingHeader(
                      title: controller.greeting,
                      onTrailingTap: controller.onBellTap,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      'اختار طريقه التواصل',
                      textAlign: TextAlign.start,
                      style: text.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Obx(
                      () => Row(
                        children: [
                          for (final CommunicationMode mode
                              in CommunicationMode.values) ...[
                            if (mode != CommunicationMode.values.first)
                              const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: SizedBox(
                                height: chipHeight,
                                child: AppChoiceChip(
                                  label: mode.label,
                                  selected: controller.mode.value == mode,
                                  onSelected: (_) => controller.selectMode(mode),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: AppSpacing.md,
                      crossAxisSpacing: AppSpacing.md,
                      childAspectRatio: cardAspectRatio,
                      children: [
                        for (final HomeNeed need in controller.needs)
                          NeedCard(
                            need: need,
                            onTap: () => controller.onNeedTap(need),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => AppBottomNav(
                items: navItems,
                currentIndex: controller.currentTab.value,
                onTap: controller.onTabTap,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 171 x 120 cards on the 390 px frame.
  static const double cardAspectRatio = 171 / 120;

  /// Chip and bar heights measured on the design; the theme's chip is taller.
  static const double chipHeight = 56;
  static const double navBarHeight = 77;

  static const List<AppBottomNavItem> navItems = <AppBottomNavItem>[
    AppBottomNavItem(icon: Icons.chat_bubble_outline_rounded, label: 'التواصل'),
    AppBottomNavItem(icon: Icons.monitor_heart_outlined, label: 'تماريني'),
    AppBottomNavItem(icon: Icons.groups_2_outlined, label: 'مقيم معى'),
    AppBottomNavItem(icon: Icons.person_outline_rounded, label: 'حسابي'),
  ];
}
