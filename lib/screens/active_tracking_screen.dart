import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../services/location_service.dart';

class ActiveTrackingScreen extends StatelessWidget {
  const ActiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final dest = provider.destinationStation;
    final line = provider.selectedLine;
    final arrived = provider.trackingState == TrackingState.arrived;

    if (dest == null || line == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          _buildStatusCard(provider, arrived, line.color),
          const SizedBox(height: 20),
          _buildJourneyCard(provider, line.color),
          const SizedBox(height: 20),
          _buildDistanceIndicator(provider, line.color),
          const Spacer(),
          OutlinedButton.icon(
            onPressed: () => _stopTracking(context, provider),
            icon: const Icon(Icons.stop_circle_outlined, color: Colors.red),
            label: const Text('หยุดติดตาม',
                style: TextStyle(color: Colors.red, fontSize: 16)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildStatusCard(
      AppProvider provider, bool arrived, Color lineColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: arrived
              ? [const Color(0xFF2E7D32), const Color(0xFF43A047)]
              : [lineColor, lineColor.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            arrived ? Icons.check_circle : Icons.gps_fixed,
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                arrived ? 'ถึงสถานีแล้ว!' : 'กำลังติดตาม GPS',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                arrived
                    ? 'เตรียมตัวลงรถได้เลย'
                    : 'จะแจ้งเตือนเมื่อใกล้ถึงปลายทาง',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyCard(AppProvider provider, Color lineColor) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStationRow(
              icon: Icons.trip_origin,
              label: 'ต้นทาง',
              name: provider.boardingStation?.nameTh ?? '-',
              color: lineColor,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Column(
                children: List.generate(
                  3,
                  (_) => Container(
                    width: 2,
                    height: 8,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: lineColor.withOpacity(0.4),
                  ),
                ),
              ),
            ),
            _buildStationRow(
              icon: Icons.flag,
              label: 'ปลายทาง',
              name: provider.destinationStation?.nameTh ?? '-',
              color: lineColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStationRow({
    required IconData icon,
    required String label,
    required String name,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            Text(name,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  Widget _buildDistanceIndicator(AppProvider provider, Color lineColor) {
    final dist = provider.distanceToDestination;
    final alert = provider.alertDistanceMeters;

    if (dist == null) {
      return Center(
        child: Column(
          children: [
            CircularProgressIndicator(color: lineColor),
            const SizedBox(height: 12),
            const Text('กำลังหาตำแหน่ง GPS...',
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    final pct = ((alert - dist) / alert).clamp(0.0, 1.0);
    String distText;
    if (dist < 1000) {
      distText = '${dist.round()} เมตร';
    } else {
      distText = '${(dist / 1000).toStringAsFixed(2)} กม.';
    }

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('ระยะห่างจากปลายทาง',
                    style: TextStyle(fontSize: 13, color: Colors.grey)),
                Text(
                  distText,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: lineColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 10,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation(lineColor),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'แจ้งเตือนเมื่อเหลือ $alert เมตร',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  void _stopTracking(BuildContext context, AppProvider provider) {
    LocationService.stopTracking();
    provider.stopTracking();
  }
}
