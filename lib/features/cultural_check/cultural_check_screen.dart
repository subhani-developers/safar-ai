import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/ai_service.dart';
import '../../../core/services/memory_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_button.dart';

class CulturalCheckScreen extends StatefulWidget {
  const CulturalCheckScreen({super.key});

  @override
  State<CulturalCheckScreen> createState() => _CulturalCheckScreenState();
}

class _CulturalCheckScreenState extends State<CulturalCheckScreen> {
  final AiService _aiService = Get.find();
  final TextEditingController _textController = TextEditingController();

  final RxString _country = 'Select a country'.obs;
  final RxString _analysis = ''.obs;
  final RxBool _isAnalyzing = false.obs;
  final RxMap<String, dynamic> _feedback = <String, dynamic>{}.obs;

  // Try to get MemoryService but don't crash if not available
  MemoryService? _memory;

  @override
  void initState() {
    super.initState();
    _loadMemoryService();
  }

  void _loadMemoryService() {
    try {
      if (Get.isRegistered<MemoryService>()) {
        _memory = Get.find<MemoryService>();
        final savedCountry = _memory?.currentCountry;
        if (savedCountry != null && savedCountry.isNotEmpty) {
          _country.value = savedCountry;
        }
      }
    } catch (e) {
      print('MemoryService not available: $e');
    }
  }

  Future<void> _analyzeText() async {
    if (_textController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter a phrase to analyze');
      return;
    }

    if (_country.value == 'Select a country') {
      Get.snackbar('Error', 'Please select a country first');
      return;
    }

    _isAnalyzing.value = true;

    try {
      final result = await _aiService.checkCulturalSensitivity(
        _textController.text,
        _country.value,
      );

      _feedback.value = result;

      // Save to memory if available
      _memory?.rememberUserContext(currentCountry: _country.value);
    } catch (e) {
      Get.snackbar('Error', 'Failed to analyze: $e');
    } finally {
      _isAnalyzing.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌍 Cultural Check'),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            onPressed: () {
              Get.snackbar(
                'AI Cultural Assistant',
                'I analyze your phrases for cultural appropriateness',
                icon: const Icon(Icons.auto_awesome),
              );
            },
          ),
        ],
      ),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              child: Column(
                children: [
                  const Icon(Icons.warning_amber, size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    'Avoid Cultural Mistakes',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'AI analyzes your phrases for cultural appropriateness',
                    style: const TextStyle(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Select Country'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _country.value == 'Select a country' ? null : _country.value,
                  decoration: const InputDecoration(
                    hintText: 'Choose destination country',
                  ),
                  items: const [
                    'Saudi Arabia', 'Japan', 'France', 'Turkey',
                    'Germany', 'United Kingdom', 'India', 'Thailand'
                  ].map((country) {
                    return DropdownMenuItem(
                      value: country,
                      child: Text(country),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      _country.value = value;
                    }
                  },
                ),
                const SizedBox(height: 16),
                const Text('What do you want to say?'),
                const SizedBox(height: 8),
                TextField(
                  controller: _textController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'e.g., "Give me water" or "How much?"',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                      () => GradientButton(
                    label: _isAnalyzing.value
                        ? '🤖 AI ANALYZING...'
                        : '✨ Check with AI',
                    icon: Icons.auto_awesome,
                    onPressed: _analyzeText,
                  ),
                ),
              ],
            ),
            Obx(() {
              if (_feedback.value.isEmpty) return const SizedBox();

              final isAppropriate = _feedback.value['isAppropriate'] ?? true;
              final riskLevel = _feedback.value['riskLevel'] ?? 'low';
              final suggestion = _feedback.value['suggestion'] ?? '';
              final why = _feedback.value['why'] ?? '';

              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isAppropriate ? Icons.check_circle : Icons.warning,
                            color: isAppropriate ? AppColors.success : AppColors.danger,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            isAppropriate ? '✓ Appropriate' : '⚠️ Caution Needed',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: riskLevel == 'high'
                                  ? AppColors.danger
                                  : riskLevel == 'medium'
                                  ? AppColors.warning
                                  : AppColors.success,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              riskLevel.toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      if (why.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          why,
                          style: const TextStyle(height: 1.5),
                        ),
                      ],
                      if (suggestion.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.lightbulb, color: AppColors.warning),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                suggestion,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}