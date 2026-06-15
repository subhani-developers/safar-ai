import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/services/theme_service.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = Get.find<ThemeService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Theme Settings',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Obx(
                    () => SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                        ),
                      ],
                      selected: {themeService.themeMode.value},
                      onSelectionChanged: (value) {
                        themeService.setThemeMode(value.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const GlassCard(
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.record_voice_over,
                    title: 'Voice Settings',
                    subtitle: 'Speech speed, voice, playback language',
                  ),
                  _SettingsTile(
                    icon: Icons.auto_awesome,
                    title: 'AI Settings',
                    subtitle: 'Provider, model, response style',
                  ),
                  _SettingsTile(
                    icon: Icons.translate,
                    title: 'Translation Settings',
                    subtitle: 'Default languages and saved history',
                  ),
                  _SettingsTile(
                    icon: Icons.storage,
                    title: 'Cache Management',
                    subtitle: 'Clear temporary offline content',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
