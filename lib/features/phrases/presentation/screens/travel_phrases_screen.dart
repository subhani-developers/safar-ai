import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../domain/models/travel_phrase_category.dart';

class TravelPhrasesScreen extends StatelessWidget {
  const TravelPhrasesScreen({super.key});

  static const categories = [
    TravelPhraseCategory(
      title: 'Airport',
      phrases: [
        TravelPhrase('Where is baggage claim?', 'أين استلام الأمتعة؟'),
        TravelPhrase('I missed my flight.', 'لقد فاتتني رحلتي.'),
      ],
    ),
    TravelPhraseCategory(
      title: 'Hotel',
      phrases: [
        TravelPhrase('I have a reservation.', 'لدي حجز.'),
        TravelPhrase(
          'Can I get the Wi-Fi password?',
          'هل يمكنني الحصول على كلمة مرور الواي فاي؟',
        ),
      ],
    ),
    TravelPhraseCategory(
      title: 'Restaurant',
      phrases: [
        TravelPhrase('I need a vegetarian meal.', 'أحتاج وجبة نباتية.'),
        TravelPhrase('Can I see the bill?', 'هل يمكنني رؤية الفاتورة؟'),
      ],
    ),
    TravelPhraseCategory(
      title: 'Taxi',
      phrases: [
        TravelPhrase('Please use the meter.', 'يرجى استخدام العداد.'),
        TravelPhrase('Take me to this address.', 'خذني إلى هذا العنوان.'),
      ],
    ),
    TravelPhraseCategory(
      title: 'Shopping',
      phrases: [
        TravelPhrase('How much does this cost?', 'كم سعر هذا؟'),
        TravelPhrase('Can you lower the price?', 'هل يمكنك تخفيض السعر؟'),
      ],
    ),
    TravelPhraseCategory(
      title: 'Hospital',
      phrases: [
        TravelPhrase('I need a doctor.', 'أحتاج إلى طبيب.'),
        TravelPhrase(
          'I am allergic to this medicine.',
          'لدي حساسية من هذا الدواء.',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Phrases')),
      body: AppBackground(
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                child: ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.record_voice_over,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    category.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  children: category.phrases
                      .map(
                        (phrase) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(phrase.source),
                          subtitle: Text(phrase.translation),
                          trailing: IconButton(
                            icon: const Icon(Icons.volume_up),
                            onPressed: () => Get.snackbar(
                              'Audio',
                              'Phrase playback queued.',
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
