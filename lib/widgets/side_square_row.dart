import 'package:flutter/material.dart';
import '../models/side_square_entry.dart';

class SideSquareRow extends StatefulWidget {
  final SideSquareEntry entry;
  final VoidCallback onDelete;
  final VoidCallback onChanged;
  final VoidCallback onQtyComplete;
  final bool autoFocusLength;

  const SideSquareRow({
    super.key,
    required this.entry,
    required this.onDelete,
    required this.onChanged,
    required this.onQtyComplete,
    this.autoFocusLength = false,
  });

  @override
  State<SideSquareRow> createState() => _SideSquareRowState();
}

class _SideSquareRowState extends State<SideSquareRow> {
  late TextEditingController lengthController;
  late TextEditingController widthController;
  late TextEditingController qtyController;

  final FocusNode lengthFocus = FocusNode();
  final FocusNode widthFocus = FocusNode();
  final FocusNode qtyFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    lengthController = TextEditingController();
    widthController = TextEditingController();
    qtyController = TextEditingController();

    _updateControllers();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.autoFocusLength) {
        lengthFocus.requestFocus();
      }
    });
  }

  @override
  void didUpdateWidget(covariant SideSquareRow oldWidget) {
    super.didUpdateWidget(oldWidget);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _updateControllers();
      }
    });
  }

  void _updateControllers() {
    if (!lengthFocus.hasFocus) {
      lengthController.text = widget.entry.length == 0
          ? ''
          : widget.entry.length.toString();
    }

    if (!widthFocus.hasFocus) {
      widthController.text = widget.entry.width == 0
          ? ''
          : widget.entry.width.toString();
    }

    if (!qtyFocus.hasFocus) {
      qtyController.text = widget.entry.qty == 0
          ? ''
          : widget.entry.qty.toString();
    }
  }

  @override
  void dispose() {
    lengthController.dispose();
    widthController.dispose();
    qtyController.dispose();

    lengthFocus.dispose();
    widthFocus.dispose();
    qtyFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              width: 65,
              child: TextField(
                controller: lengthController,
                focusNode: lengthFocus,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) {
                  widget.entry.length = double.tryParse(v) ?? 0;
                  widget.onChanged();
                },
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(widthFocus);
                },
              ),
            ),

            const SizedBox(width: 6),

            SizedBox(
              width: 65,
              child: TextField(
                controller: widthController,
                focusNode: widthFocus,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) {
                  widget.entry.width = double.tryParse(v) ?? 0;
                  widget.onChanged();
                },
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(qtyFocus);
                },
              ),
            ),

            const SizedBox(width: 6),

            SizedBox(
              width: 55,
              child: TextField(
                controller: qtyController,
                focusNode: qtyFocus,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) {
                  widget.entry.qty = double.tryParse(v) ?? 0;
                  widget.onChanged();
                },
              ),
            ),

            const SizedBox(width: 6),

            Radio<int>(
              visualDensity: VisualDensity.compact,
              value: 1,
              groupValue: widget.entry.side,
              onChanged: (value) {
                setState(() {
                  widget.entry.side = value;
                });

                widget.onChanged();

                if (widget.entry.length > 0 &&
                    widget.entry.width > 0 &&
                    widget.entry.qty > 0) {
                  widget.onQtyComplete();
                }
              },
            ),

            const Text("1"),

            Radio<int>(
              visualDensity: VisualDensity.compact,
              value: 2,
              groupValue: widget.entry.side,
              onChanged: (value) {
                setState(() {
                  widget.entry.side = value;
                });

                widget.onChanged();

                if (widget.entry.length > 0 &&
                    widget.entry.width > 0 &&
                    widget.entry.qty > 0) {
                  widget.onQtyComplete();
                }
              },
            ),

            const Text("2"),

            const SizedBox(width: 8),

            SizedBox(
              width: 50,
              child: Text(
                widget.entry.total.toStringAsFixed(2),
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            IconButton(
              onPressed: widget.onDelete,
              icon: const Icon(Icons.close, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
