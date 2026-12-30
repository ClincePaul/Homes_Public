import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:provider/provider.dart';

class RefNumberTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final bool isEditable;
  final ValueChanged<String>? onChanged;
  final TextStyle? labelStyle; // Optional TextStyle for the label
  final TextStyle?
      textStyle; // Optional TextStyle for the text inside the TextField
  final double height; // Added parameter for height of the TextField
  final int flex; // Added parameter for flex to control width
  final bool hideBorder;
  final bool requiredMark;
  final bool isEmptyBorder;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? hintStyle;
  final Function(String name)? onsubmitted;
  final TextInputType? textInputType;
  final bool fielddate;
  final Color? prefixIconColor;
  final double? size;
  final VoidCallback? onTap;
  final bool enableTap;
  final FocusNode? focusNode;
  final double? custamizeLeftPadding;
  final Color? borderColor;
  final VoidCallback? onSuffixTap;
  final double? suffixiconSize;
  final Object? prefixIcon; // IconData or FaIconData
  final Object? suffixIcon;
  // Added parameter to hide the border

  // Constructor to accept controller, hintText, labelText, isEditable, labelStyle, textStyle, height, flex, and hideBorder as parameters
  const RefNumberTextField({
    super.key,
    this.controller,
    this.hintText,
    this.textInputType,
    this.onsubmitted,
    this.onChanged,
    this.fielddate = false,
    this.labelText,
    required this.isEditable, // Receive the isEditable variable
    this.labelStyle, // Optional labelStyle parameter
    this.textStyle, // Optional textStyle parameter
    this.height = 30, // Default height of 30, can be overridden
    this.flex = 1, // Default flex is 1, can be overridden
    this.hideBorder = false, // Default is false, meaning border is visible
    this.requiredMark = false,
    this.isEmptyBorder = false,
    this.inputFormatters,
    this.hintStyle,
    this.prefixIcon,
    this.prefixIconColor,
    this.size,
    this.onTap,
    this.enableTap = false,
    this.focusNode,
    this.custamizeLeftPadding,
    this.borderColor,
    this.onSuffixTap,
    this.suffixIcon,
    this.suffixiconSize,
  });

  @override
  State<RefNumberTextField> createState() => _RefNumberTextFieldState();
}

class _RefNumberTextFieldState extends State<RefNumberTextField> {
  late bool _isEmpty;
  VoidCallback? _controllerListener;

  @override
  void initState() {
    super.initState();

    _isEmpty = widget.controller?.text.isEmpty ?? true;

    if (widget.controller != null) {
      _controllerListener = () {
        if (!mounted) return;
        setState(() {
          _isEmpty = widget.controller?.text.isEmpty ?? true;
        });
      };
      widget.controller!.addListener(_controllerListener!);
    }
  }

  @override
  void dispose() {
    if (widget.controller != null && _controllerListener != null) {
      widget.controller!.removeListener(_controllerListener!);
    }
    super.dispose();
  }

  Widget _icon(Object? icon, double size, Color color) => switch (icon) {
        FaIconData fa => FaIcon(fa, size: size, color: color),
        IconData data => Icon(data, size: size, color: color),
        _ => const SizedBox.shrink(),
      };

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: widget.flex, // Use the flex value passed from the parent widget
      child: Padding(
        padding: EdgeInsets.only(left: widget.custamizeLeftPadding ?? 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(
                      widget.labelText ??
                          '', // Use the labelText passed from the parent widget
                      style: widget.labelStyle ??
                          const TextStyle(
                              fontWeight: FontWeight
                                  .bold), // Use the labelStyle, or default to bold if null
                    ),
                  ),
                ),
                if (widget.requiredMark == true)
                  const Text(
                    '*',
                    style: TextStyle(
                      color: Colors.red, // Red color for asterisk
                      fontWeight: FontWeight.bold, // Make the asterisk bold
                    ),
                  ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              height: widget.height, // Set the height of the TextField
              child: TextField(
                focusNode: widget.focusNode,
                onTap: () async {
                  if (widget.enableTap && widget.onTap != null) {
                    // widget.onTap!(); // Call your custom tap handler
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusManager.instance.primaryFocus?.unfocus();
                      widget.onTap?.call();
                    });
                    return; // Skip default date logic
                  }

                  if (widget.fielddate) {
                    // Dismiss keyboard
                    FocusScope.of(context).requestFocus(FocusNode());

                    final currentDate = DateTime.parse(CoreConsts.currentdate);

                    final DateTime? picked = await showCustomDatePicker(
                      context,
                      initialDate: currentDate,
                      firstDate: DateTime(currentDate.year - 100,
                          currentDate.month, currentDate.day),
                      lastDate: DateTime(currentDate.year + 100,
                          currentDate.month, currentDate.day),
                    );

                    if (picked != null) {
                      final formatted =
                          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

                      widget.controller?.text = formatted;

                      if (widget.onChanged != null) {
                        widget.onChanged!(formatted);
                      }
                    }
                  }
                },

                keyboardType: widget.textInputType,
                onSubmitted: widget.onsubmitted,
                onChanged: (value) {
                  if (widget.onChanged != null) {
                    widget.onChanged!(
                        value); // Invoke the callback with the current value
                  }
                },
                controller: widget
                    .controller, // Set the controller passed from the parent widget
                enabled: widget
                    .isEditable, // Use the isEditable parameter to enable/disable the TextField
                style: widget.textStyle ??
                    TextStyle(
                        fontSize: 14,
                        color: Colors.blueGrey.shade700,
                        fontWeight: FontWeight
                            .bold), // Use the textStyle passed from the parent widget or default to black text
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: widget.hintStyle ??
                      TextStyle(
                        fontSize: 12, // Default font size
                        color: Colors.grey.shade600, // Default hint text color
                        // fontStyle: FontStyle.italic, // Default font style
                      ),

                  prefixIcon: widget.prefixIcon != null
                      ? Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(
                                width: 3,
                              ),
                              _icon(
                                widget.prefixIcon,
                                widget.size ?? 18,
                                widget.prefixIconColor ??
                                    Provider.of<ColorNotifier>(context)
                                        .selectedColor,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              // Replace with your icon
                              Container(
                                height: 22,
                                width: 1,
                                color: Colors.grey.shade300,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                              ),
                            ],
                          ),
                        )
                      : null,

                  suffixIcon: widget.suffixIcon != null
                      ? GestureDetector(
                          onTap: widget.onSuffixTap, // Custom callback
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: _icon(
                              widget.suffixIcon,
                              widget.suffixiconSize ?? 18,
                              Provider.of<ColorNotifier>(context).selectedColor,
                            ),
                          ),
                        )
                      : null,
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 0,
                    minHeight: 0,
                  ),
                  // Use the hintText passed from the parent widget
                  border: widget.hideBorder
                      ? InputBorder.none
                      : const OutlineInputBorder(
                          borderRadius: BorderRadius.zero, // Sharp corners
                        ),
                  enabledBorder: widget.hideBorder
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(3), // Rounded corners
                          //  borderSide: BorderSide(color: Colors.grey),
                          borderSide: BorderSide(
                            color: widget.isEmptyBorder &&
                                    _isEmpty // && (controller!.text.isEmpty ?? true)
                                ? ColorConstants
                                    .brightRed // Set border color to red if it's empty and isEmptyBorder is true
                                : widget.borderColor ??
                                    Colors.black, // Otherwise, keep it grey
                          ),
                        ),
                  focusedBorder: widget.hideBorder
                      ? InputBorder.none
                      : OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(3), // Rounded corners
                          borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2), // Assuming blue is the focus color
                        ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 10.0,
                  ),
                ),
                inputFormatters: widget.inputFormatters,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
