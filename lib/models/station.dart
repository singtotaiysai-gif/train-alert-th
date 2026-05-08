class Station {
  final String id;
  final String nameEn;
  final String nameTh;
  final double lat;
  final double lng;
  final String lineId;
  final int order;
  final List<String> interchangeLineIds;

  const Station({
    required this.id,
    required this.nameEn,
    required this.nameTh,
    required this.lat,
    required this.lng,
    required this.lineId,
    required this.order,
    this.interchangeLineIds = const [],
  });

  @override
  bool operator ==(Object other) => other is Station && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
