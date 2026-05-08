import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../providers/app_provider.dart';
import '../models/station.dart';
import '../data/bangkok_stations.dart';
import '../services/location_service.dart';

enum StationSelectMode { boarding, destination }

class SelectStationScreen extends StatefulWidget {
  final StationSelectMode mode;
  const SelectStationScreen({super.key, required this.mode});

  @override
  State<SelectStationScreen> createState() => _SelectStationScreenState();
}

class _SelectStationScreenState extends State<SelectStationScreen> {
  String _search = '';
  Position? _currentPos;
  bool _loadingGps = false;

  @override
  void initState() {
    super.initState();
    if (widget.mode == StationSelectMode.boarding) {
      _fetchGps();
    }
  }

  Future<void> _fetchGps() async {
    setState(() => _loadingGps = true);
    final pos = await LocationService.getNearestPosition();
    if (mounted) setState(() { _currentPos = pos; _loadingGps = false; });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final lineId = provider.selectedLine!.id;
    final lineColor = provider.selectedLine!.color;
    final stations = getStationsForLine(lineId);

    final filtered = _search.isEmpty
        ? stations
        : stations
            .where((s) =>
                s.nameTh.contains(_search) ||
                s.nameEn.toLowerCase().contains(_search.toLowerCase()))
            .toList();

    // Sort by proximity if we have GPS and mode is boarding
    List<Station> sorted = List.from(filtered);
    if (_currentPos != null && widget.mode == StationSelectMode.boarding) {
      sorted.sort((a, b) {
        final da = Geolocator.distanceBetween(
            _currentPos!.latitude, _currentPos!.longitude, a.lat, a.lng);
        final db = Geolocator.distanceBetween(
            _currentPos!.latitude, _currentPos!.longitude, b.lat, b.lng);
        return da.compareTo(db);
      });
    }

    final isBoarding = widget.mode == StationSelectMode.boarding;
    final title = isBoarding ? 'เลือกสถานีต้นทาง' : 'เลือกสถานีปลายทาง';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: lineColor,
        foregroundColor: provider.selectedLine!.textColor,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหาสถานี...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          if (isBoarding && _loadingGps)
            Container(
              color: lineColor.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: lineColor),
                  ),
                  const SizedBox(width: 8),
                  const Text('กำลังหาสถานีใกล้เคียง...',
                      style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
          if (isBoarding && _currentPos != null && !_loadingGps)
            Container(
              color: lineColor.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.gps_fixed, size: 14, color: lineColor),
                  const SizedBox(width: 6),
                  Text('เรียงตามระยะห่างจากตำแหน่งปัจจุบัน',
                      style: TextStyle(fontSize: 12, color: lineColor)),
                ],
              ),
            ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: sorted.length,
              separatorBuilder: (_, __) => const SizedBox(height: 6),
              itemBuilder: (context, i) {
                final station = sorted[i];
                double? dist;
                if (_currentPos != null) {
                  dist = Geolocator.distanceBetween(
                    _currentPos!.latitude,
                    _currentPos!.longitude,
                    station.lat,
                    station.lng,
                  );
                }

                final isNearest =
                    _currentPos != null && isBoarding && i == 0 && _search.isEmpty;

                return _StationTile(
                  station: station,
                  lineColor: lineColor,
                  distance: dist,
                  isNearest: isNearest,
                  isDisabled: widget.mode == StationSelectMode.destination &&
                      provider.boardingStation?.id == station.id,
                  onTap: () {
                    if (widget.mode == StationSelectMode.boarding) {
                      provider.setBoardingStation(station);
                    } else {
                      provider.setDestinationStation(station);
                    }
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StationTile extends StatelessWidget {
  final Station station;
  final Color lineColor;
  final double? distance;
  final bool isNearest;
  final bool isDisabled;
  final VoidCallback onTap;

  const _StationTile({
    required this.station,
    required this.lineColor,
    required this.distance,
    required this.isNearest,
    required this.isDisabled,
    required this.onTap,
  });

  String _formatDist(double meters) {
    if (meters < 1000) return '${meters.round()} ม.';
    return '${(meters / 1000).toStringAsFixed(1)} กม.';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isDisabled
          ? Colors.grey.shade100
          : isNearest
              ? lineColor.withOpacity(0.08)
              : Colors.white,
      borderRadius: BorderRadius.circular(12),
      elevation: isNearest ? 2 : 1,
      child: InkWell(
        onTap: isDisabled ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isDisabled ? Colors.grey : lineColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(color: lineColor.withOpacity(0.4), blurRadius: 4)
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          station.nameTh,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: isDisabled
                                ? Colors.grey.shade400
                                : Colors.black87,
                          ),
                        ),
                        if (isNearest) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: lineColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text('ใกล้สุด',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10)),
                          ),
                        ],
                        if (station.interchangeLineIds.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          const Icon(Icons.swap_horiz,
                              size: 14, color: Colors.grey),
                        ],
                      ],
                    ),
                    Text(
                      station.nameEn,
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              if (distance != null)
                Text(
                  _formatDist(distance!),
                  style: TextStyle(
                      fontSize: 12,
                      color: isNearest ? lineColor : Colors.grey.shade500,
                      fontWeight:
                          isNearest ? FontWeight.bold : FontWeight.normal),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
