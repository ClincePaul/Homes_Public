import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

class SearchBarWithButton extends StatefulWidget {
  final VoidCallback? onPressed; // Callback for the ElevatedButton's onPressed
  final TextEditingController
      searchValue; // TextEditingController for the search field
  final Function(String)
      onSubmitted; // Function to be called when search is submitted
  final VoidCallback? onCancelPressed;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final double? width;
  final FocusNode? focusNode;

  SearchBarWithButton(
      {required this.searchValue,
      required this.onPressed,
      required this.onSubmitted,
      this.onCancelPressed,
      this.hintText,
      this.inputFormatters,
      this.focusNode,
      this.width});

  @override
  State<SearchBarWithButton> createState() => _SearchBarWithButtonState();
}

class _SearchBarWithButtonState extends State<SearchBarWithButton> {
  bool _isFocused = false; // Track if the search bar is focused
  bool _hasText = false; // Track if the text field contains any text
  bool _isInvalidInput =
      false; // Flag to check if the input is invalid (non-numeric)
  bool _isEmptySearch =
      false; // Flag to check if the search was triggered without text
  bool _showErrorMessage = false; // Flag to show the error message
  FocusNode _focusNode = FocusNode(); // FocusNode for the TextField
  late VoidCallback _textListener;

  @override
  void initState() {
    super.initState();

    // _focusNode.addListener(() {
    //   setState(() {
    //     _isFocused = _focusNode.hasFocus;
    //   });
    // });

    // // Add listener to update _hasText when the text in the TextField changes
    // widget.searchValue.addListener(() {
    //   setState(() {
    //     _hasText = widget.searchValue.text
    //         .isNotEmpty; // Track whether the TextField contains text
    //   });
    // });

    _focusNode.addListener(_focusListener);

    _textListener = () {
      if (!mounted) return; // safety check
      setState(() {
        _hasText = widget.searchValue.text.isNotEmpty;
      });
    };

    widget.searchValue.addListener(_textListener);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _focusNode.removeListener(_focusListener);
    widget.searchValue.removeListener(_textListener);
    super.dispose();
  }

  // Function to check if the input is a valid number
  bool _isValidNumber(String input) {
    final number = num.tryParse(input);
    return number != null;
  }

  void _focusListener() {
    if (!mounted) return;
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // Calculate font size based on screen width
    double fontSize = screenWidth >= 600
        ? 16 // Larger font for tablets
        : screenWidth >= 400
            ? 14 // Medium font for medium screen sizes (phones)
            : 12; // Smaller font for smaller devices

    //setting the search bars height --------------------------------------------

    final double width = MediaQuery.of(context).size.width;
    double searchbarheight = 6;
    if (width >= 1200) {
      searchbarheight = 6;
    } else if (width >= 600 && width <= 600) {
      //================> use  ResponsiveHeights.height(context),
      // Tablet
      searchbarheight = 4;
    } else {
      // Mobile
      searchbarheight = 1;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: searchbarheight, horizontal: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: widget.width ?? MediaQuery.of(context).size.width * 0.650,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blueGrey.shade100),
              color: Colors.white,
              borderRadius: BorderRadius.circular(3),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                // Search Icon
                Padding(
                  padding: const EdgeInsets.only(
                    left: 1,
                  ),
                  child: CustomIconButton(
                    onTap: () {
                      if (_hasText) {
                        // If there's text, clear the text
                        widget.searchValue.clear();
                        if (widget.onCancelPressed != null) {
                          widget
                              .onCancelPressed!(); // Call the cancel function if provided
                        }
                      }
                    },
                    icon: _hasText ? Icons.cancel : Icons.search,
                    iconColor:
                        Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                ),
                // Divider

                Container(
                  height: 25,
                  width: 1,
                  color: const Color(0xFFB0BEC5),
                ),
                // Hint Text inside the TextField
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: TextField(
                      onTapOutside: (p0) => FocusScope.of(context).unfocus(),
                      focusNode: widget.focusNode ?? _focusNode,
                      controller: widget.searchValue,
                      inputFormatters: widget.inputFormatters,
                      style: TextStyle(
                          fontSize: fontSize + 1,
                          fontWeight:
                              FontWeight.bold), // Dynamically set the font size

                      onChanged: (value) {
                        setState(() {
                          // Hide error message when the user types
                          _showErrorMessage = false;
                          _isInvalidInput = !_isValidNumber(value);
                          widget.onCancelPressed!();
                        });
                      },
                      onSubmitted: (value) {
                        setState(() {
                          _isEmptySearch = widget.searchValue.text.isEmpty;
                          _showErrorMessage = _isEmptySearch;
                        });

                        widget.onSubmitted(value);
                      },

                      decoration: InputDecoration(
                        hintText: widget.hintText ?? "Search...",
                        hintStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey.shade700,
                            fontSize: fontSize - 1),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: CustomIconButton(
                    onTap: () {
                      setState(() {
                        _isEmptySearch = widget.searchValue.text.isEmpty;
                        _showErrorMessage = _isEmptySearch;
                      });

                      if (widget.onPressed != null) {
                        widget.onPressed!();
                      }
                      _focusNode.requestFocus();
                    },
                    icon: Icons.send,
                    iconSize: 22,
                    buttonSize: 35,
                    iconColor:
                        Provider.of<ColorNotifier>(context).selectedColor,
                  ),
                )
              ],
            ),
          ),
          // Error message below the search bar (aligned to the right)
          Visibility(
            visible: _showErrorMessage,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 3,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.arrow_outward_outlined,
                        color: Colors.red,
                        size: 20,
                      ),
                      SizedBox(width: 3),
                      Text(
                        'Please fill out this field',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
