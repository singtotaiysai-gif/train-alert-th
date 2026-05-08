import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../services/location_service.dart';
import '../services/notification_service.dart';
import 'select_line_screen.dart';
import 'select_station_screen.dart';
import 'active_tracking_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'แจ้งเตือนรถไฟฟ้า',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, _) {
          if (provider.isTracking || provider.trackingState == TrackingState.arrived) {
            return const ActiveTrackingScreen();
          }
          return _buildSetupView(context, provider);
        },
      ),
    );
  }

  Widget _buildSetupView(BuildContext context, AppProvider provider) {
    final canStart = provider.selectedLine != null &&
        provider.boardingStation != null &&
        provider.destinationStation != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          _buildHeroCard(),
          const SizedBox(height: 24),
          _buildStepCard(
            step: 1,
            title: 'เลือกสาย',
            subtitle: provider.selectedLine?.nameTh ?? 'กดเพื่อเลือกสายรถไฟฟ้า',
            color: provider.selectedLine != null
                ? provider.selectedLine!.color
                : Colors.grey.shade400,
            icon: Icons.train,
            isDone: provider.selectedLine != null,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SelectLineScreen()),
            ),
          ),
          const SizedBox(height: 12),
          _buildStepCard(
            step: 2,
            title: 'สถานีต้นทาง',
            subtitle: provider.boardingStation?.nameTh ?? 'เลือกสถานีที่จะขึ้นรถ',
            color: provider.boardingStation != null
                ? provider.selectedLine!.color
                : Colors.grey.shade400,
            icon: Icons.location_on,
            isDone: provider.boardingStation != null,
            enabled: provider.selectedLine != null,
            onTap: provider.selectedLine == null
                ? null
                : () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectStationScreen(
                          mode: StationSelectMode.boarding,
                        ),
                      ),
                    ),
          ),
          const SizedBox(height: 12),
          _buildStepCard(
            step: 3,
            title: 'สถานีปลายทาง',
            subtitle: provider.destinationStation?.nameTh ?? 'เลือกสถานีที่จะลงรถ',
            color: provider.destinationStation != null
                ? provider.selectedLine!.color
                : Colors.grey.shade400,
            icon: Icons.flag,
            isDone: provider.destinationStation != null,
            enabled: provider.boardingStation != null,
            onTap: provider.boardingStation == null
                ? null
                : () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectStationScreen(
                          mode: StationSelectMode.destination,
                        ),
                      ),
                    ),
          ),
          const SizedBox(height: 32),
          if (canStart)
            FilledButton.icon(
              onPressed: () => _startTracking(context, provider),
              icon: const Icon(Icons.play_arrow, size: 28),
              label: const Text(
                'เริ่มติดตาม GPS',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1A237E),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          Icon(Icons.notifications_active, color: Colors.white, size: 48),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'แจ้งเตือนก่อนถึงสถานี',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'ระบบจะแจ้งเตือนเมื่อใกล้ถึงสถานีปลายทาง',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard({
    required int step,
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required bool isDone,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 1,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: enabled ? color.withValues(alpha: 0.15) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isDone ? Icons.check_circle : icon,
                  color: enabled ? color : Colors.grey.shade400,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ขั้นตอนที่ $step: $title',
                      style: TextStyle(
                        fontSize: 12,
                        color: enabled ? Colors.grey.shade600 : Colors.grey.shade400,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: enabled ? Colors.black87 : Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: enabled ? Colors.grey.shade500 : Colors.grey.shade300,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startTracking(BuildContext context, AppProvider provider) async {
    final granted = await LocationService.requestPermission();
    if (!granted) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('กรุณาอนุญาตการเข้าถึง GPS ในการตั้งค่าแอป'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    await NotificationService.requestPermissions();
    provider.startTracking();
    if (context.mounted) {
      LocationService.startTracking(context);
    }
  }
}
