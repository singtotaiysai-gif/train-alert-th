import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('ตั้งค่า',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: 'การแจ้งเตือน'),
          const SizedBox(height: 8),
          _SettingsCard(
            children: [
              _NotificationOption(
                mode: NotificationMode.soundAndVibration,
                label: 'เสียง + สั่น',
                icon: Icons.volume_up,
                current: provider.notificationMode,
                onTap: () => provider
                    .setNotificationMode(NotificationMode.soundAndVibration),
              ),
              const Divider(height: 1),
              _NotificationOption(
                mode: NotificationMode.soundOnly,
                label: 'เสียงอย่างเดียว',
                icon: Icons.music_note,
                current: provider.notificationMode,
                onTap: () => provider
                    .setNotificationMode(NotificationMode.soundOnly),
              ),
              const Divider(height: 1),
              _NotificationOption(
                mode: NotificationMode.vibrationOnly,
                label: 'สั่นอย่างเดียว',
                icon: Icons.vibration,
                current: provider.notificationMode,
                onTap: () => provider
                    .setNotificationMode(NotificationMode.vibrationOnly),
              ),
              const Divider(height: 1),
              _NotificationOption(
                mode: NotificationMode.silent,
                label: 'ไม่มีเสียง / ไม่สั่น',
                icon: Icons.notifications_off,
                current: provider.notificationMode,
                onTap: () =>
                    provider.setNotificationMode(NotificationMode.silent),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _SectionHeader(title: 'ระยะแจ้งเตือน'),
          const SizedBox(height: 8),
          _SettingsCard(
            children: [
              for (final dist in [200, 300, 500, 800, 1000])
                Column(
                  children: [
                    _DistanceOption(
                      meters: dist,
                      current: provider.alertDistanceMeters,
                      onTap: () => provider.setAlertDistance(dist),
                    ),
                    if (dist != 1000) const Divider(height: 1),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),
          _SectionHeader(title: 'เกี่ยวกับแอป'),
          const SizedBox(height: 8),
          _SettingsCard(
            children: [
              _InfoRow(icon: Icons.info_outline, label: 'เวอร์ชัน', value: '1.0.0'),
              const Divider(height: 1),
              _InfoRow(
                  icon: Icons.train,
                  label: 'ข้อมูลสถานี',
                  value: 'BTS / MRT / ARL'),
              const Divider(height: 1),
              _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'พิกัด GPS',
                  value: 'ข้อมูลโดยประมาณ'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1A237E),
        letterSpacing: 0.5,
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 1,
      child: Column(children: children),
    );
  }
}

class _NotificationOption extends StatelessWidget {
  final NotificationMode mode;
  final String label;
  final IconData icon;
  final NotificationMode current;
  final VoidCallback onTap;

  const _NotificationOption({
    required this.mode,
    required this.label,
    required this.icon,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selected = current == mode;
    return ListTile(
      leading: Icon(icon,
          color: selected ? const Color(0xFF1A237E) : Colors.grey.shade500),
      title: Text(label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            color: selected ? const Color(0xFF1A237E) : Colors.black87,
          )),
      trailing: selected
          ? const Icon(Icons.check_circle, color: Color(0xFF1A237E))
          : null,
      onTap: onTap,
      dense: true,
    );
  }
}

class _DistanceOption extends StatelessWidget {
  final int meters;
  final int current;
  final VoidCallback onTap;

  const _DistanceOption({
    required this.meters,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selected = current == meters;
    final label = meters < 1000 ? '$meters เมตร' : '1 กิโลเมตร';
    return ListTile(
      leading: Icon(Icons.radar,
          color: selected ? const Color(0xFF1A237E) : Colors.grey.shade500),
      title: Text(label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            color: selected ? const Color(0xFF1A237E) : Colors.black87,
          )),
      trailing: selected
          ? const Icon(Icons.check_circle, color: Color(0xFF1A237E))
          : null,
      onTap: onTap,
      dense: true,
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade500),
      title: Text(label),
      trailing: Text(value,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
      dense: true,
    );
  }
}
