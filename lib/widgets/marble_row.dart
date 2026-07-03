import 'package:flutter/material.dart';
import '../models/marble_entry.dart';

class MarbleRow extends StatefulWidget {
  final MarbleEntry entry;
  final VoidCallback onDelete;
  final VoidCallback onChanged;
  final VoidCallback onQtyComplete;
  final bool isSquareFeet;
  final bool autoFocusLength;

  const MarbleRow({
    super.key,
    required this.entry,
    required this.onDelete,
    required this.onChanged,
    required this.onQtyComplete,
    this.isSquareFeet = false,
    this.autoFocusLength = false,
  });

  @override
  State<MarbleRow> createState() => _MarbleRowState();
}

class _MarbleRowState extends State<MarbleRow> {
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
  void didUpdateWidget(covariant MarbleRow oldWidget) {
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
    final result = widget.isSquareFeet
        ? widget.entry.squareFeet
        : widget.entry.totalFeet;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Row(
        children: [
          Expanded(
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

          const SizedBox(width: 8),

          Expanded(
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

          const SizedBox(width: 8),

          Expanded(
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
              onSubmitted: (_) {
                if (widget.entry.length > 0 &&
                    widget.entry.width > 0 &&
                    widget.entry.qty > 0) {
                  widget.onQtyComplete();
                }
              },
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              result.toStringAsFixed(2),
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
    );
  }
}
