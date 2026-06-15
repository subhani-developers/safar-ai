import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/ai_service.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_button.dart';
import '../../core/theme/app_colors.dart';

class ApiTestScreen extends StatefulWidget {
  const ApiTestScreen({super.key});

  @override
  State<ApiTestScreen> createState() => _ApiTestScreenState();
}

class _ApiTestScreenState extends State<ApiTestScreen> {
  final AiService _aiService = Get.find<AiService>();
  final TextEditingController _testPrompt = TextEditingController();
  final RxString _response = ''.obs;
  final RxBool _isLoading = false.obs;
  final RxString _apiStatus = 'Not tested'.obs;

  Future<void> testApiConnection() async {
    _isLoading.value = true;
    _apiStatus.value = 'Testing...';
    
    try {
      final result = await _aiService.testApiConnection();
      _apiStatus.value = '✅ Connected!';
      _response.value = result;
    } catch (e) {
      _apiStatus.value = '❌ Failed: $e';
      _response.value = 'Error: $e';
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> testCustomPrompt() async {
    if (_testPrompt.text.isEmpty) return;
    
    _isLoading.value = true;
    _response.value = 'Thinking...';
    
    try {
      final result = await _aiService.travelSupport(_testPrompt.text);
      _response.value = result;
    } catch (e) {
      _response.value = 'Error: $e';
    } finally {
      _isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔧 API Debug Tool'),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            GlassCard(
              child: Column(
                children: [
                  const Text(
                    'API Connection Status',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Obx(() => Text(
                    _apiStatus.value,
                    style: TextStyle(
                      color: _apiStatus.value.contains('✅') 
                          ? AppColors.success 
                          : _apiStatus.value.contains('❌')
                              ? AppColors.danger
                              : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  )),
                  const SizedBox(height: 16),
                  GradientButton(
                    label: _isLoading.value ? 'Testing...' : 'Test API Connection',
                    icon: Icons.check_circle,
                    onPressed: testApiConnection,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassCard(
              child: Column(
                children: [
                  const Text(
                    'Custom API Test',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _testPrompt,
                    decoration: const InputDecoration(
                      hintText: 'Enter a test prompt...',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 12),
                  GradientButton(
                    label: _isLoading.value ? 'Sending...' : 'Send to AI',
                    icon: Icons.send,
                    onPressed: testCustomPrompt,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => _response.value.isNotEmpty
                ? GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'AI Response:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        SelectableText(_response.value),
                      ],
                    ),
                  )
                : const SizedBox()),
          ],
        ),
      ),
    );
  }
}