class SideSquareEntry {
  double length;
  double width;
  double qty;
  int? side;

  SideSquareEntry({
    required this.length,
    required this.width,
    required this.qty,
    this.side,
  });

  double get total {
    if (side == null) return 0;

    double result = (length * qty) / 12;

    if (side == 2) {
      result *= 2;
    }

    return result;
  }

  Map<String, dynamic> toJson() {
    return {'length': length, 'width': width, 'qty': qty, 'side': side};
  }

  factory SideSquareEntry.fromJson(Map<String, dynamic> json) {
    return SideSquareEntry(
      length: (json['length'] ?? 0).toDouble(),
      width: (json['width'] ?? 0).toDouble(),
      qty: (json['qty'] ?? 0).toDouble(),
      side: json['side'],
    );
  }
}
