import 'package:flutter/material.dart';

class RadioButtonHelper extends StatefulWidget {
  final List<String> options;
  final Function(String?)? onChanged;

  const RadioButtonHelper({
    super.key,
    required this.options,
    this.onChanged,
  });

  @override
  State<RadioButtonHelper> createState() => _RadioButtonHelperState();
}

class _RadioButtonHelperState extends State<RadioButtonHelper> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    // Set "All" as default selection if it exists
    if (widget.options.contains('All')) {
      selectedValue = 'All';
      if (widget.onChanged != null) widget.onChanged!(selectedValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> rows = [];

    for (int i = 0; i < widget.options.length; i += 2) {
      List<Widget> rowChildren = [];

      rowChildren.add(_buildRadioOption(widget.options[i]));

      if (i + 1 < widget.options.length) {
        rowChildren.add(_buildRadioOption(widget.options[i + 1]));
      } else {
        rowChildren.add(const Spacer());
      }

      rows.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: rowChildren),
      ));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: rows,
    );
  }

  Widget _buildRadioOption(String option) {
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedValue = option;
          });
          if (widget.onChanged != null) widget.onChanged!(option);
        },
        child: Row(
          children: [
            Radio<String>(
              value: option,
              groupValue: selectedValue,
              onChanged: (value) {
                setState(() {
                  selectedValue = value;
                });
                if (widget.onChanged != null) widget.onChanged!(value);
              },
            ),
            Flexible(
              child: Text(
                option,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.blueGrey.shade600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
