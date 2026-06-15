import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../domain/models/country_guide.dart';

class CountryGuideScreen extends StatelessWidget {
  const CountryGuideScreen({super.key});

  static const guides = [
    CountryGuide(
      country: 'Saudi Arabia',
      emoji: 'SA',
      greeting: 'Use respectful greetings and modest tone.',
      etiquette: 'Dress modestly and respect prayer times.',
      tipping: '10-15% is appreciated in restaurants.',
      mistakes: 'Avoid public arguments and culturally sensitive jokes.',
      emergencyNumber: '911 / 999',
    ),
    CountryGuide(
      country: 'Japan',
      emoji: 'JP',
      greeting: 'Bow lightly and speak softly.',
      etiquette: 'Queue carefully and avoid phone calls on trains.',
      tipping: 'Tipping is not expected.',
      mistakes: 'Do not point chopsticks at people or food.',
      emergencyNumber: '110 Police, 119 Fire/Ambulance',
    ),
    CountryGuide(
      country: 'France',
      emoji: 'FR',
      greeting: 'Start with bonjour before asking questions.',
      etiquette: 'Polite openings matter in shops and restaurants.',
      tipping: 'Service is included; small rounding is common.',
      mistakes: 'Avoid starting interactions only in English.',
      emergencyNumber: '112',
    ),
    CountryGuide(
      country: 'Turkey',
      emoji: 'TR',
      greeting: 'Friendly greetings and tea offers are common.',
      etiquette: 'Remove shoes when entering some homes.',
      tipping: '5-10% is common for good service.',
      mistakes: 'Do not reject hospitality abruptly.',
      emergencyNumber: '112',
    ),
    CountryGuide(
      country: 'Germany',
      emoji: 'DE',
      greeting: 'Use direct, polite language.',
      etiquette: 'Punctuality is expected.',
      tipping: 'Round up 5-10% in restaurants.',
      mistakes: 'Avoid crossing streets on red lights.',
      emergencyNumber: '112',
    ),
    CountryGuide(
      country: 'United Kingdom',
      emoji: 'UK',
      greeting: 'Polite small talk is normal.',
      etiquette: 'Queueing is strongly respected.',
      tipping: '10-12.5% if service is not included.',
      mistakes: 'Do not skip queues or speak too loudly indoors.',
      emergencyNumber: '999 / 112',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Country Guide')),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SectionTitle('Popular Countries'),
            ...guides.map((guide) => _CountryCard(guide)),
          ],
        ),
      ),
    );
  }
}

class _CountryCard extends StatelessWidget {
  const _CountryCard(this.guide);

  final CountryGuide guide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GlassCard(
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: 8),
          leading: CircleAvatar(
            backgroundColor: AppColors.primary.withValues(alpha: 0.12),
            child: Text(guide.emoji),
          ),
          title: Text(
            guide.country,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          subtitle: Text(guide.greeting),
          children: [
            _InfoRow('Etiquette', guide.etiquette),
            _InfoRow('Tipping', guide.tipping),
            _InfoRow('Common mistakes', guide.mistakes),
            _InfoRow('Emergency', guide.emergencyNumber),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(value),
    );
  }
}
