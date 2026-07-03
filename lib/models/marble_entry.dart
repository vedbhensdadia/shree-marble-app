class MarbleEntry {
  double length;
  double width;
  double qty;

  MarbleEntry({required this.length, required this.width, required this.qty});

  // Running Square Feet (Perimeter based)

  double get perimeter {
    return (length * 2) + (width * 2);
  }

  double get totalInches {
    return perimeter * qty;
  }

  double get totalFeet {
    return totalInches / 12;
  }

  // Square Feet

  double get squareInches {
    return length * width * qty;
  }

  double get squareFeet {
    return squareInches / 144;
  }

  Map<String, dynamic> toJson() {
    return {'length': length, 'width': width, 'qty': qty};
  }

  factory MarbleEntry.fromJson(Map<String, dynamic> json) {
    return MarbleEntry(
      length: (json['length'] ?? 0).toDouble(),
      width: (json['width'] ?? 0).toDouble(),
      qty: (json['qty'] ?? 0).toDouble(),
    );
  }
}
