import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../controllers/emergency_controller.dart';

class EmergencyScreen extends GetView<EmergencyController> {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Assistant')),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              gradient: const LinearGradient(
                colors: [AppColors.danger, Color(0xFFB91C1C)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fast local help for urgent situations',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Choose a category to generate phrases, next actions, and support.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SectionTitle('Emergency Categories'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.28,
              ),
              itemBuilder: (context, index) {
                final category = controller.categories[index];
                return Obx(
                  () => InkWell(
                    onTap: () => controller.select(category),
                    borderRadius: BorderRadius.circular(20),
                    child: GlassCard(
                      padding: const EdgeInsets.all(16),
                      gradient: controller.selectedCategory.value == category
                          ? LinearGradient(
                              colors: [
                                AppColors.danger.withValues(alpha: 0.92),
                                AppColors.warning.withValues(alpha: 0.78),
                              ],
                            )
                          : null,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: controller.selectedCategory.value == category
                                ? Colors.white
                                : AppColors.danger,
                          ),
                          const Spacer(),
                          Text(
                            category,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color:
                                      controller.selectedCategory.value ==
                                          category
                                      ? Colors.white
                                      : null,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Obx(
              () => GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.selectedCategory.value,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      controller.phraseFor(controller.selectedCategory.value),
                    ),
                    const SizedBox(height: 12),
                    if (controller.isLoading.value)
                      const LinearProgressIndicator()
                    else
                      ...controller.actions.map(
                        (action) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.check_circle,
                            color: AppColors.success,
                          ),
                          title: Text(action),
                        ),
                      ),
                    Wrap(
                      spacing: 8,
                      children: [
                        ActionChip(
                          label: const Text('Generate AI suggestions'),
                          onPressed: () => controller.select(
                            controller.selectedCategory.value,
                          ),
                        ),
                        ActionChip(
                          label: const Text('Play audio'),
                          onPressed: () =>
                              Get.snackbar('Audio', 'Translated audio queued.'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
