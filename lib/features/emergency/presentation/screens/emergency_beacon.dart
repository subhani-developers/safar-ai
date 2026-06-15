import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/services/ai_service.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/memory_service.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';


class EmergencyBeacon extends StatefulWidget {
  const EmergencyBeacon({super.key});

  @override
  State<EmergencyBeacon> createState() => _EmergencyBeaconState();
}

class _EmergencyBeaconState extends State<EmergencyBeacon> {
  final AiService _aiService = Get.find();
  final LocationService _locationService = Get.find<LocationService>();
  final StorageService _storage = Get.find();
  final MemoryService _memory = Get.find();

  String? _emergencyMessage;
  bool _isGenerating = false;
  String _location = 'Fetching location...';
  String _selectedCountry = 'your current location';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _getLocation();
    _loadUserCountry();
  }

  Future<void> _getLocation() async {
    setState(() {
      _location = 'Getting location...';
    });

    final position = await _locationService.getCurrentLocation();

    setState(() {
      if (position != null) {
        _location = _locationService.getDisplayAddress();
      } else {
        _location = 'Location: Enable GPS for precise location';
      }
    });
  }

  void _loadUserCountry() {
    _selectedCountry = _memory.currentCountry ?? 'your current location';
  }

  Future<void> _generateEmergencyMessage() async {
    setState(() => _isGenerating = true);

    final medicalInfo = _storage.read<String>('medical_info') ?? 'No medical conditions specified';
    final locationText = _locationService.hasLocation
        ? _locationService.getLocationString()
        : 'Unknown location';

    final message = await _aiService.generateEmergencyMessage(
      location: locationText,
      medicalInfo: medicalInfo,
      country: _selectedCountry,
    );

    setState(() {
      _emergencyMessage = message;
      _isGenerating = false;
    });
  }

  Future<void> _shareMessage() async {
    if (_emergencyMessage != null) {
      await Share.share(_emergencyMessage!);
    }
  }

  Future<void> _copyToClipboard() async {
    if (_emergencyMessage != null) {
      await Clipboard.setData(ClipboardData(text: _emergencyMessage!));
      Get.snackbar('Copied', 'Emergency message copied to clipboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚨 Emergency SOS Beacon'),
        backgroundColor: AppColors.danger,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              gradient: const LinearGradient(
                colors: [AppColors.danger, Color(0xFFB91C1C)],
              ),
              child: Column(
                children: [
                  const Icon(Icons.sos, size: 64, color: Colors.white),
                  const SizedBox(height: 16),
                  Text(
                    'EMERGENCY BEACON',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'One-tap emergency help message with location',
                    style: const TextStyle(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppColors.danger),
                      const SizedBox(width: 8),
                      Text(
                        'Current Location',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _location,
                    style: const TextStyle(fontSize: 14),
                  ),
                  if (!_locationService.hasLocation) ...[
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _getLocation,
                      icon: const Icon(Icons.refresh, size: 16),
                      label: const Text('Retry Location'),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.medical_information, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            labelText: 'Medical Info (allergies, conditions)',
                            hintText: 'e.g., No allergies, diabetic',
                          ),
                          onChanged: (value) {
                            _storage.write('medical_info', value);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Obx(
                  () => _locationService.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : GradientButton(
                label: _isGenerating ? 'GENERATING SOS...' : '🔴 ACTIVATE EMERGENCY BEACON',
                icon: Icons.sos,
                onPressed: _generateEmergencyMessage,
              ),
            ),
            if (_emergencyMessage != null) ...[
              const SizedBox(height: 24),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.message, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Your Emergency Message',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.danger.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SelectableText(
                        _emergencyMessage!,
                        style: const TextStyle(height: 1.5),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _copyToClipboard,
                            icon: const Icon(Icons.copy),
                            label: const Text('Copy'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _shareMessage,
                            icon: const Icon(Icons.share),
                            label: const Text('Share'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}