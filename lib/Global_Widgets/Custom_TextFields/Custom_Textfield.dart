import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Registration_Place_Controller.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/CustomBottomsheet.dart';
import 'package:homes/Global_Widgets/Date_Pickers/Custom_Datepicker.dart';
import 'package:homes/Global_Widgets/Search_bars/Filter_SearchBar.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

List<Map<String?, dynamic>> selectedData = [
  {'Country': 0, 'Country name': ""}, // Default value for country
  {'State': 0, 'State name': ""}, // Default value for state
  {'District': 0, 'District name': ""} // Default value for district
];

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String label;
  final Color? labelColor;
  final Color? prefixiconcolor;
  final int? labelfontsize;
  final double? iconsize;
  final FontWeight? labelFontWeight;
  final TextInputType keyboardType;
  //final IconData? prefixIcon;
   final Object? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final void Function(String)? onSubmitted;
  final int?
      apiParameter; // Nullable parameter to distinguish between state and district
  final PlaceController? placeController;
  final ValueSetter<String>? onSelectedValue;
  final bool readOnly;
  final bool isRequired;
  final String? Function(String? string)? validateField;
  final VoidCallback? suffixiconpressed;
  final FocusNode? focusNode;
  final String? searchType; // New parameter for search type
  final int? maxLines;
  final Color? textColor;
  final bool? forceUpperCase;
  // New parameter to control divider visibility
  final FontWeight? textFontWeight;
  final double? textfontsize;
  final TextAlign? textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final VoidCallback? onTap;
  final String? text;
  final bool? isvalueisempty;
  final bool? obscureText;
  final EdgeInsets? contentpadding;
  final TextInputAction? textInputAction;
  final bool? showhelpertext;
  final VoidCallback? onControllerValueChanged;
  final Alignment? labelAlignment;
  final Color? borderColor;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    this.labelColor,
    this.prefixiconcolor,
    this.labelfontsize,
    this.labelFontWeight,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.onChanged,
    this.obscureText = false,
    this.forceUpperCase = true,
    this.apiParameter,
    this.placeController,
    this.onSelectedValue,
    this.readOnly = false,
    this.validateField,
    this.onSubmitted,
    this.contentpadding,
    this.isRequired = false,
    this.suffixIcon,
    this.focusNode,
    this.searchType, // Initialize new parameter
    this.maxLines,
    this.textColor,
    this.iconsize,
    this.textAlign,
    this.inputFormatters,
    // Default to true to show divider
    this.textFontWeight,
    this.textfontsize,
    this.height,
    this.onTap,
    this.text,
    this.isvalueisempty,
    this.textInputAction,
    this.showhelpertext,
    this.suffixiconpressed,
    this.onControllerValueChanged,
    this.labelAlignment,
    this.borderColor,
  }) : assert(
          !(readOnly && apiParameter != null && placeController == null),
          'PlaceController must be provided if readOnly is true and apiParameter is not null',
        );

  @override
  State<CustomTextField> createState() => CustomTextFieldState();
}

class CustomTextFieldState extends State<CustomTextField> {
  List<dynamic> filteredOptionsData = [];

  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    // Add focus listener
    widget.focusNode?.addListener(() {
      if (mounted) {
        setState(() {
          _isFocused = widget.focusNode!.hasFocus;
        });
      }
    });
  }

  @override
  void dispose() {
    widget.focusNode?.removeListener(() {});
    super.dispose();
  }

  Color? iconcolor;
  String? _errorText;
  
  bool validate() {
    final error = widget.validateField?.call(widget.controller?.text);
    setState(() {
      _errorText = error;
    });
    return error == null;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.prefixiconcolor != null) {
      iconcolor = widget.prefixiconcolor;
    } else {
      iconcolor = Provider.of<ColorNotifier>(context).selectedColor;
    }
    double? validHeight = widget.height;
    if (validHeight != null && validHeight <= 0) {
      validHeight = null; // Remove invalid height
    }

    return SizedBox(
      height: validHeight,
      child: TextFormField(
        obscureText: widget.obscureText!,
        textCapitalization: TextCapitalization.characters,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        readOnly: widget.readOnly,
        validator: widget.validateField,
        controller: widget.controller,
        focusNode: widget.focusNode,
        textInputAction: widget.textInputAction,
        onTap: widget.readOnly
            ? () {
                if (widget.onTap != null) {
                  widget.onTap!();
                } else if (widget.label == 'DOB') {
                  selectDate(context);
                } else if (widget.apiParameter != null) {
                  showOptions(context);
                }
              }
            : null,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        style: TextStyle(
          fontWeight: widget.textFontWeight ?? FontWeight.bold,
          // fontSize: _getFontSize(context),
          fontSize: widget.textfontsize ?? FontSizes.body(context),
          color: widget.textColor ?? Colors.black,
          //overflow: TextOverflow.ellipsis
        ),
        textAlign: widget.textAlign ?? TextAlign.start,
        decoration: InputDecoration(
          contentPadding: widget.contentpadding,
          isDense: true,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          label: Container(
            constraints: const BoxConstraints(maxWidth: 200),
            alignment: widget.labelAlignment, //used for align the label txet left or right but this cause all other textfields border vanish issue 
            child: Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  WidgetSpan(
                    child: Text(
                      _errorText ?? widget.label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: widget.labelfontsize != null
                            ? widget.labelfontsize!.toDouble()
                            //: _getFontSize(context),
                            : FontSizes.body(context) - 1,
                        color: widget.labelColor ?? Colors.grey.shade600,
                        fontWeight: widget.textFontWeight ?? FontWeight.w500,
                      ),
                    ),
                  ),
                  if (widget.isRequired)
                    const WidgetSpan(
                      child: Text(
                        '*',
                        style: TextStyle(color: ColorConstants.brightRed),
                      ),
                    ),
                ],
              ),
            ),
          ),

           
          errorStyle: const TextStyle(
            color: Colors.red, // Your error text color
            fontSize: 8.5,
            height: 0, // Your error font size
            fontWeight: FontWeight.bold, // Optional bold style
          ),
          helperText: widget.showhelpertext == true ? ' ' : null,
          helperStyle: const TextStyle(fontSize: 6, height: 0),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(3)),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: widget.borderColor ?? (widget.isvalueisempty == true ? Colors.red : Colors.grey),
                width: 1.0), // Default border color
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: _isFocused
                  ? Colors.blue
                  : (widget.isvalueisempty == true
                      ? Colors.red
                      : const Color.fromARGB(255, 144, 162, 197)),
              width: 2.5,
            ),
          ),
          errorBorder: widget.isvalueisempty == true
              ? const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red, width: 2),
                )
              : null,
          prefixIcon: widget.prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                          border: Border(
                              right: BorderSide(
                                  color: Colors.grey.shade300, width: 1))),
                      child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          // child: Icon(widget.prefixIcon,
                          //     size: widget.iconsize,
                          //     //color: Colors.blueGrey.shade500,
                          //     color: iconcolor)
                              child: switch (widget.prefixIcon) {
  FaIconData fa => Center(
      widthFactor: 1,
      child: FaIcon(fa, size: widget.iconsize, color: iconcolor),
    ),
  IconData data => Icon(data, size: widget.iconsize, color: iconcolor),
  _ => const SizedBox.shrink(),
}
                              )),
                )
              : null,
          suffixIcon: widget.suffixIcon != null
              ? InkWell(
                  onTap: widget.suffixiconpressed,
                  child: widget.suffixIcon,
                )
              : null,
        ),
        maxLines: widget.maxLines ?? 1,
        keyboardType: widget.keyboardType,
        inputFormatters: [
          if (widget.inputFormatters != null) ...widget.inputFormatters!,
          if (widget.forceUpperCase!)
            TextInputFormatter.withFunction((oldValue, newValue) {
              return newValue.copyWith(
                text: newValue.text.toUpperCase(),
              );
            }),
        ],
      ),
    );
  }

  Future<void> selectDate(BuildContext context) async {
    if (CoreConsts.currentdate.isEmpty) {
      return;
    }

    final DateTime? referenceDate = DateTime.tryParse(CoreConsts.currentdate);
    if (referenceDate == null) {
      return;
    }

    final DateTime? picked = await showCustomDatePicker(
      context,
      initialDate: referenceDate,
      firstDate: DateTime(
          referenceDate.year - 100, referenceDate.month, referenceDate.day),
      lastDate: DateTime(
          referenceDate.year + 1000, referenceDate.month, referenceDate.day),
    );

    if (picked != null && widget.controller != null) {
      // Format the selected date to 'dd/MM/yyyy'
      String formattedDate = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';

      // Set the formatted date in the controller's text
      widget.controller!.text = formattedDate;
    }
  }

  void showOptions(BuildContext context) async {
    try {
      final optionsData = await widget.placeController!
          .fetchOptions(widget.apiParameter!, context);

      List<dynamic> filteredOptionsData = optionsData.toList();

      CustomBottomSheet.show(
        context: context,

        //isScrollControlled: true,
        builder: (context, scrollController) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Container(
                height: 480,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: const AssetImage(
                        'assets/imgs/map.png'), // Add your world map image path here
                    fit: BoxFit
                        .fill, // Cover the whole bottom sheet with the image
                    colorFilter: ColorFilter.mode(
                      // ignore: deprecated_member_use
                      Colors.black.withOpacity(
                          0.6), // Adjust the opacity to fade the image (0.0 = no fade, 1.0 = fully black)
                      BlendMode.darken, // Darken the image for a fading effect
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Row(
                        children: [
                          Text('Choose Your ${widget.searchType}',
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          const Spacer(),
                          CustomIconButton(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              icon: Icons.cancel,
                              iconColor: Colors.white)
                        ],
                      ),
                    ),
                    Container(
                      width: 640,
                      padding: const EdgeInsets.all(10),
                      child: SearchBarWidget(
                        onChanged: (value) {
                          setState(() {
                            if (value.isEmpty) {
                              filteredOptionsData = optionsData.toList();
                            } else {
                              filteredOptionsData = optionsData.where((option) {
                                return option['displayvalue']
                                    .toLowerCase()
                                    .contains(value.toLowerCase());
                              }).toList();
                            }
                          });
                        },
                        popUpMenu: () async {
                          return null; // Implement your pop-up menu logic if needed
                        },
                        hintText: 'Search ${widget.searchType} ',
                        // Use the new parameter for hint text

                        needPopUp: false,
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredOptionsData.length,
                        itemBuilder: (BuildContext context, int index) {
                          return ListTile(
                              title: Row(
                                children: [
                                  const Icon(
                                    Icons
                                        .radio_button_unchecked, // This is the icon you want to display
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    filteredOptionsData[index]['displayvalue'],
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              onTap: () {
                                if (widget.controller != null) {
                                  widget.controller!.text =
                                      '${filteredOptionsData[index]['displayvalue']}';

                                  setState(() {
                                    for (var data in selectedData) {
                                      if (data.containsKey(widget.searchType)) {
                                        // Update the value for the searchType key
                                        data[widget.searchType] =
                                            filteredOptionsData[index]
                                                ['datavalue'];

                                        // Update the corresponding name field (e.g., Country name, State name, District name)
                                        if (widget.searchType == 'Country') {
                                          data['Country name'] =
                                              filteredOptionsData[index]
                                                  ['displayvalue'];
                                        } else if (widget.searchType ==
                                            'State') {
                                          data['State name'] =
                                              filteredOptionsData[index]
                                                  ['displayvalue'];
                                        } else if (widget.searchType ==
                                            'District') {
                                          data['District name'] =
                                              filteredOptionsData[index]
                                                  ['displayvalue'];
                                        }
                                      }
                                    }
                                  });
                                  // Call the onSelectedValue callback if it's provided
                                  if (widget.onSelectedValue != null) {
                                    widget.onSelectedValue!(
                                      '${filteredOptionsData[index]['displayvalue']}#${filteredOptionsData[index]['datavalue']}',
                                    );
                                  }

                                  Navigator.pop(
                                      context); // Close the popup and return to the previous screen
                                }
                              });
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    } catch (e) {
      //
    }
  }

}
