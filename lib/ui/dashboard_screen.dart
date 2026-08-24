import 'package:flutter/material.dart';
import '../models/point_of_interest.dart';
import '../services/audio_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final PluggableAudioService _audioService = PluggableAudioService();
  bool _isTracking = true;
  PointOfInterest? _activePOI;

  final List<String> _availableThemes = [
    'Indigenous Lore',
    'Regional History',
    'Spooky & Lore',
    'Culinary Trails',
  ];
  final Set<String> _selectedThemes = {'Regional History', 'Indigenous Lore'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0E12),
      appBar: AppBar(
        backgroundColor: const Color(0xFF161922),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.cyan.shade600,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('YONDA', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
            ),
            const SizedBox(width: 8),
            const Text('Invisible Passenger', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(_isTracking ? Icons.gps_fixed : Icons.gps_off, color: _isTracking ? Colors.cyan : Colors.grey),
            onPressed: () {
              setState(() {
                _isTracking = !_isTracking;
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Theme selector bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: const Color(0xFF161922),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _availableThemes.map((theme) {
                  final isSelected = _selectedThemes.contains(theme);
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: isSelected,
                      label: Text(theme, style: TextStyle(fontSize: 12, color: isSelected ? Colors.cyanAccent : Colors.grey.shade400)),
                      backgroundColor: const Color(0xFF242836),
                      selectedColor: Colors.cyan.withOpacity(0.2),
                      checkmarkColor: Colors.cyanAccent,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedThemes.add(theme);
                          } else {
                            _selectedThemes.remove(theme);
                          }
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Active Narrative / Status Card
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.cyan.withOpacity(0.1),
                        border: Border.all(color: Colors.cyan.shade400, width: 2),
                      ),
                      child: const Icon(Icons.headphones, color: Colors.cyan, size: 36),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Passenger Ambient Listener Active',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ready to stream geolocated narratives as you cruise.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
