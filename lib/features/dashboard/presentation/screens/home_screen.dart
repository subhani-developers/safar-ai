import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../../../../api_test_screen.dart';
import '../../../../app/routes/app_pages.dart';
import '../../../../core/services/theme_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../controllers/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = Get.find<ThemeService>();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        'Ready for Saudi Arabia?',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: themeService.toggleDarkMode,
                  icon: const Icon(Icons.dark_mode_outlined),
                ),
                IconButton(
                  tooltip: 'Profile',
                  onPressed: () => Get.toNamed(AppRoutes.profile),
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),
            const SizedBox(height: 24),
            GlassCard(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              child: InkWell(
               onTap: () => Get.toNamed(AppRoutes.chat),
                borderRadius: BorderRadius.circular(24),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.mic, color: Colors.white),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Speak Now',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Start AI voice conversation',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),

                    const Icon(Icons.arrow_forward_ios, color: Colors.white),
                  ],
                ),
              ),
            ),
            /*  GlassCard(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How can Safar AI help you today?',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton.icon(
                            onPressed: () => Get.toNamed(AppRoutes.chat),
                            icon: const Icon(Icons.mic),
                            label: const Text('Ask by voice'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primary,
                            ),
                          )
                          .animate(
                            onPlay: (controller) => controller.repeat(),
                          )
                          .shimmer(duration: 1800.ms),
                      SizedBox(height: 8,),
                      const Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 42,
                      ),
                    ],
                  ),
                ],
              ),
            ),*/
            const SectionTitle('Quick Actions'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.quickActions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.24,
              ),
              itemBuilder: (context, index) {
                final item = controller.quickActions[index];
                return InkWell(
                  onTap: () => Get.toNamed(item.route),
                  borderRadius: BorderRadius.circular(20),
                  child: GlassCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: item.color.withValues(alpha: 0.12),
                          child: Icon(item.icon, color: item.color),
                        ),
                        SizedBox(height: 6),
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SectionTitle('Travel Tips'),
            ...controller.travelTips.map(
              (tip) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lightbulb_outline,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(tip)),
                    ],
                  ),
                ),
              ),
            ),
            const SectionTitle('Popular Countries'),
            SizedBox(
              height: 86,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.countries.length,
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) => Chip(
                  avatar: const Icon(Icons.public, size: 18),
                  label: Text(controller.countries[index]),
                  padding: const EdgeInsets.all(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
