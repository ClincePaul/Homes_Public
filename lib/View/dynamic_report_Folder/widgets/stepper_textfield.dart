import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StepperTextfield extends StatefulWidget {
  final int startValue;
  final int endValue;
  final int displayValue;
  final ValueChanged<int>? onChanged; 

  const StepperTextfield({
    super.key,
    required this.startValue,
    required this.endValue,
    required this.displayValue,
    this.onChanged,
  });

  @override
  State<StepperTextfield> createState() => _StepperTextfieldState();
}

class _StepperTextfieldState extends State<StepperTextfield> {
  late TextEditingController _controller;

  late int currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.displayValue;

    _controller = TextEditingController(
      text: currentValue.toString(),
    );
  }

  void increaseValue() {
    if (currentValue < widget.endValue) {
      setState(() {
        currentValue++;
        _controller.text = currentValue.toString();
      });
      widget.onChanged?.call(currentValue); 
    }
  }

  void decreaseValue() {
    if (currentValue > widget.startValue) {
      setState(() {
        currentValue--;
        _controller.text = currentValue.toString();
      });
      widget.onChanged?.call(currentValue);
    }
  }

  void validateTypedValue(String value) {
    if (value.isEmpty) {
      return;
    }

    int? enteredValue = int.tryParse(value);

    if (enteredValue == null) {
      _controller.text = currentValue.toString();

      return;
    }

    /// LESS THAN START VALUE
    if (enteredValue < widget.startValue) {
      enteredValue = widget.startValue;
    }

    /// GREATER THAN END VALUE
    else if (enteredValue > widget.endValue) {
      enteredValue = widget.endValue;
    }

    currentValue = enteredValue;

    _controller.value = TextEditingValue(
      text: enteredValue.toString(),
      selection: TextSelection.collapsed(
        offset: enteredValue.toString().length,
      ),
    );
    widget.onChanged?.call(currentValue);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      width: 80,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade500
        ),
      ),
      child: Row(
        children: [
          /// TEXTFIELD
          Expanded(
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
              onChanged: validateTypedValue,
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(
                  bottom: 22,
                ),
              ),
            ),
          ),

          /// BUTTON SECTION
          SizedBox(
            width: 30,
            child: Column(
              children: [
                /// UP BUTTON
                Expanded(
                  child: InkWell(
                    onTap: increaseValue,
                    child: Container(
                      alignment: Alignment.center,
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.keyboard_arrow_up,
                        size: 18,
                      ),
                    ),
                  ),
                ),

                /// DOWN BUTTON
                Expanded(
                  child: InkWell(
                    onTap: decreaseValue,
                    child: Container(
                      alignment: Alignment.center,
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
