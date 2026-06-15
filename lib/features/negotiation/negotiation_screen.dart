import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/ai_service.dart';
import '../../../core/services/memory_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_button.dart';

class NegotiationScreen extends StatefulWidget {
  const NegotiationScreen({super.key});

  @override
  State<NegotiationScreen> createState() => _NegotiationScreenState();
}

class _NegotiationScreenState extends State<NegotiationScreen> {
  final AiService _aiService = Get.find();
  final MemoryService _memory = Get.find();

  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _targetController = TextEditingController();

  final RxString _country = ''.obs;
  final RxString _strategy = ''.obs;
  final RxBool _isLoading = false.obs;

  @override
  void initState() {
    super.initState();
    _country.value = _memory.currentCountry ?? 'Select a country';
  }

  Future<void> _getStrategy() async {
    if (_itemController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter what you want to buy');
      return;
    }

    if (_priceController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter the asked price');
      return;
    }

    if (_country.value == 'Select a country') {
      Get.snackbar('Error', 'Please select a country');
      return;
    }

    _isLoading.value = true;

    final strategy = await _aiService.negotiationStrategy(
      item: _itemController.text,
      askedPrice: _priceController.text,
      targetPrice: _targetController.text.isEmpty ? '50% of asking' : _targetController.text,
      country: _country.value,
    );

    _strategy.value = strategy;
    _isLoading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('💰 AI Negotiation Coach'),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            onPressed: () {
              Get.snackbar(
                'AI Negotiation Coach',
                'I help you get the best prices while being respectful',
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
                colors: [AppColors.secondary, AppColors.accent],
              ),
              child: Column(
                children: [
                  const Icon(Icons.sell, size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    'Negotiate Like a Local',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'AI-powered strategies for fair prices',
                    style: TextStyle(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassCard(
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _country.value == 'Select a country' ? null : _country.value,
                    decoration: const InputDecoration(
                      labelText: '🇱🇷 Country',
                      prefixIcon: Icon(Icons.public),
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
                  TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      labelText: '🛍️ What are you buying?',
                      hintText: 'e.g., Carpet, Taxi ride, Hotel room',
                      prefixIcon: Icon(Icons.shopping_bag),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: '💰 Asked Price',
                      hintText: 'e.g., 200',
                      prefixIcon: Icon(Icons.currency_rupee),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _targetController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: '🎯 Target Price (optional)',
                      hintText: 'e.g., 100 or leave blank for AI suggestion',
                      prefixIcon: Icon(Icons.flag),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Obx(
                        () => GradientButton(
                      label: _isLoading.value
                          ? '🤖 AI THINKING...'
                          : '✨ Get Negotiation Strategy',
                      icon: Icons.auto_awesome,
                      onPressed: _getStrategy,
                    ),
                  ),
                ],
              ),
            ),
            Obx(() {
              if (_strategy.value.isEmpty) return const SizedBox();

              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.auto_awesome, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Text(
                            'AI Strategy',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _strategy.value,
                          style: const TextStyle(height: 1.6),
                        ),
                      ),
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