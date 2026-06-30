// lib/screens/product/widgets/color_selector.dart
import 'package:flutter/material.dart';

class ColorSelector extends StatefulWidget {
  final List<String> colors;
  final Function(String) onColorSelected;
  
  const ColorSelector({
    super.key,
    required this.colors,
    required this.onColorSelected,
  });

  @override
  State<ColorSelector> createState() => _ColorSelectorState();
}

class _ColorSelectorState extends State<ColorSelector> {
  String? _selectedColor;

  @override
  void initState() {
    super.initState();
    if (widget.colors.isNotEmpty) {
      _selectedColor = widget.colors.first;
      widget.onColorSelected(_selectedColor!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: widget.colors.map((color) {
        final isSelected = _selectedColor == color;
        return ChoiceChip(
          label: Text(color),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              _selectedColor = color;
              widget.onColorSelected(color);
            });
          },
          selectedColor: Colors.blue,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : null,
          ),
        );
      }).toList(),
    );
  }
}