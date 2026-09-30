import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';

class CustomDropdown extends StatefulWidget {
  final List<String> options;
  final String? selectedValue;

  final Function(String)? onChange;

  const CustomDropdown({super.key, required this.options, this.selectedValue, this.onChange});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  late String selectedValue = '';

  @override
  void initState() {
    selectedValue = widget.selectedValue ?? widget.options.first;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(vertical: Dimensions.h(10)),
      padding: EdgeInsets.symmetric(horizontal: Dimensions.w(12)),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withAlpha(30), // dark background
        border: Border.all(color: theme.colorScheme.onSurface, width: 1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: SizedBox(
        height: Dimensions.h(40),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedValue,
            isDense: false,
            dropdownColor: theme.colorScheme.surface, // dropdown background
            icon: Icon(Icons.keyboard_arrow_down, color: theme.colorScheme.onSurface),
            style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 16),
            items: widget.options.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                selectedValue = newValue!;
              });
              widget.onChange?.call(selectedValue);
            },
          ),
        ),
      ),
    );
  }
}
