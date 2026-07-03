class MeasurementEntry {
  double length;
  double width;
  double qty;
  int? side;

  MeasurementEntry({
    required this.length,
    required this.width,
    required this.qty,
    this.side,
  });

  Map<String, dynamic> toJson() {
    return {'length': length, 'width': width, 'qty': qty, 'side': side};
  }

  factory MeasurementEntry.fromJson(Map<String, dynamic> json) {
    return MeasurementEntry(
      length: (json['length'] ?? 0).toDouble(),
      width: (json['width'] ?? 0).toDouble(),
      qty: (json['qty'] ?? 0).toDouble(),
      side: json['side'],
    );
  }
}
