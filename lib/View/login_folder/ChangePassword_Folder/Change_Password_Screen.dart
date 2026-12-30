import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/Appbars/customAppbar.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Custom_TextFields/Custom_Textfield.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/login_folder/ChangePassword_Folder/Change_Password_Helper_Class.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:provider/provider.dart';

class ChangePassword extends StatefulWidget {
  final TextEditingController userIdController;
  const ChangePassword({super.key, required this.userIdController});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final TextEditingController oldpasswordcontroller = TextEditingController();
  final TextEditingController newpasswordcontroller = TextEditingController();
  final TextEditingController retypepasswordcontroller =
      TextEditingController();
  final FocusNode useridfocusnode = FocusNode();
  final FocusNode oldPasswordfocusnode = FocusNode();
  final FocusNode newpasswordfocusnode = FocusNode();
  final FocusNode confirmpasswordfocusnode = FocusNode();

  TextEditingController usersidcontroller = TextEditingController();

  bool showcolor = false;
  bool _obscureText = true;
  bool _obscureText1 = true;

  @override
  void initState() {
    super.initState();
    usersidcontroller.text = widget.userIdController.text;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) FocusScope.of(context).requestFocus(useridfocusnode);
    });
  }

  @override
  void dispose() {
    oldpasswordcontroller.dispose();
    newpasswordcontroller.dispose();
    retypepasswordcontroller.dispose();
    usersidcontroller.dispose();
    useridfocusnode.dispose();
    oldPasswordfocusnode.dispose();
    newpasswordfocusnode.dispose();
    confirmpasswordfocusnode.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _togglePasswordVisibility1() {
    setState(() {
      _obscureText1 = !_obscureText1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final containerWidth = screenWidth * 0.55;
    return Scaffold(
      appBar: const CustomAppBar(
        showbaseButton: true,
        showcurrentversion: false,
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              // image: const AssetImage(HTTPService.image),
              image: NetworkImage(
                NetworkImageConstants.hospitalBgImage,
              ),
              fit: BoxFit.cover,

              colorFilter: ColorFilter.mode(
                // ignore: deprecated_member_use
                const Color.fromARGB(255, 0, 33, 94).withOpacity(0.3),
                BlendMode.darken,
              ),
            ),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: screenHeight),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (screenWidth >= 1200)
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 40),
                      width: screenWidth * 0.55,
                      height: 424,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: Colors.blueGrey.shade200, width: 1),
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: Row(
                        children: [
                          Container(
                              color: Colors.white,
                              width: containerWidth * 0.45,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 40,
                                    color: Colors.grey.shade50,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Image.network(
                                            NetworkImageConstants
                                                .hospitalHeader,
                                            fit: BoxFit.fill,
                                            errorBuilder:
                                                ImageHelpers.errorBuilder,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  Image.asset(
                                    CommonImages
                                        .forgetPassword, // Replace with your image path
                                    height: MediaQuery.of(context).size.height *
                                        0.40,
                                    width: MediaQuery.of(context).size.width *
                                        0.75,
                                  ),
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Container(
                                    height: 40,
                                    color: Colors.grey.shade50,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Image.network(
                                            NetworkImageConstants
                                                .hospitalFooter,
                                            fit: BoxFit.fill,
                                            errorBuilder:
                                                ImageHelpers.errorBuilder,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )),
                          Expanded(
                            child: Container(
                                color: Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, top: 12, bottom: 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 13, right: 3, top: 4),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              'Reset Password',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black38,
                                                  fontSize: FontSizes.heading(
                                                          context) +
                                                      3),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            const Icon(
                                              Icons.key,
                                              color: Colors.black38,
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        'User Id:',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: FontSizes.body(context),
                                            color: Colors.blueGrey.shade700),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      CustomTextField(
                                        controller: usersidcontroller,
                                        focusNode: useridfocusnode,
                                        onSubmitted: (_) {
                                          FocusScope.of(context).requestFocus(
                                              oldPasswordfocusnode);
                                        },
                                        prefixIcon: Icons.lock_person,
                                        label: 'Enter your old password',
                                        labelColor: Colors.grey,
                                        height: 38,
                                        // Or your desired formatters
                                        forceUpperCase: false,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Text(
                                        'Old Password :',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: FontSizes.body(context),
                                            color: Colors.blueGrey.shade700),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      CustomTextField(
                                        focusNode: oldPasswordfocusnode,
                                        onSubmitted: (_) {
                                          FocusScope.of(context).requestFocus(
                                              newpasswordfocusnode);
                                        },
                                        controller: oldpasswordcontroller,
                                        prefixIcon: Icons.lock_person,
                                        label: 'Enter your old password',
                                        labelColor: Colors.grey,
                                        height: 38,

                                        // Or your desired formatters
                                        forceUpperCase: false,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(
                                                  r'.*')), // allows everything
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Text(
                                        'New Password :',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: FontSizes.body(context),
                                            color: showcolor
                                                ? Colors.red
                                                : Colors.blueGrey.shade700),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      CustomTextField(
                                        isRequired: true,
                                        controller: newpasswordcontroller,
                                        focusNode: newpasswordfocusnode,
                                        onSubmitted: (_) {
                                          FocusScope.of(context).requestFocus(
                                              confirmpasswordfocusnode);
                                        },
                                        obscureText: _obscureText1,
                                        suffixIcon: InkWell(
                                          onTap: _togglePasswordVisibility1,
                                          child: Icon(
                                            _obscureText1
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor,
                                          ),
                                        ),
                                        prefixIcon: Icons.lock,
                                        prefixiconcolor: showcolor
                                            ? Colors.red
                                            : Provider.of<ColorNotifier>(
                                                    context,
                                                    listen: false)
                                                .selectedColor,
                                        label: 'Enter your New password',
                                        isvalueisempty:
                                            showcolor ? true : false,
                                        labelColor: showcolor
                                            ? Colors.red
                                            : Colors.grey,
                                        height: 38,
                                        textColor: showcolor
                                            ? Colors.red
                                            : Colors.black,
                                        forceUpperCase: false,
                                        onChanged: (p0) {
                                          if (newpasswordcontroller.text
                                                  .trim() !=
                                              retypepasswordcontroller.text
                                                  .trim()) {
                                            setState(() {
                                              showcolor = true;
                                            });
                                          } else {
                                            setState(() {
                                              showcolor = false;
                                            });
                                          }
                                        },
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                            RegExp(
                                                r'[^\s]+'), // Disallows whitespace (spaces, tabs, newlines)
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Text(
                                        'Confirm Password :',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: FontSizes.body(context),
                                            color: showcolor
                                                ? Colors.red
                                                : Colors.blueGrey.shade700),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      CustomTextField(
                                        controller: retypepasswordcontroller,
                                        focusNode: confirmpasswordfocusnode,
                                        onSubmitted: (_) {
                                          handlePasswordResetSubmission(
                                            context: context,
                                            userIdController: usersidcontroller,
                                            oldPasswordController:
                                                oldpasswordcontroller,
                                            newPasswordController:
                                                newpasswordcontroller,
                                            retypePasswordController:
                                                retypepasswordcontroller,
                                          );
                                        },
                                        isRequired: true,
                                        obscureText: _obscureText,
                                        suffixIcon: InkWell(
                                          onTap: _togglePasswordVisibility,
                                          child: Icon(
                                            _obscureText
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: Provider.of<ColorNotifier>(
                                                    context)
                                                .selectedColor,
                                          ),
                                        ),
                                        prefixIcon: Icons.lock,
                                        prefixiconcolor: showcolor
                                            ? Colors.red
                                            : Provider.of<ColorNotifier>(
                                                    context,
                                                    listen: false)
                                                .selectedColor,
                                        label: 'Confirm your password',
                                        isvalueisempty:
                                            showcolor ? true : false,
                                        labelColor: showcolor
                                            ? Colors.red
                                            : Colors.grey,
                                        height: 38,
                                        textColor: showcolor
                                            ? Colors.red
                                            : Colors.black,
                                        forceUpperCase: false,
                                        onChanged: (p0) {
                                          if (newpasswordcontroller.text
                                                  .trim() !=
                                              retypepasswordcontroller.text
                                                  .trim()) {
                                            setState(() {
                                              showcolor = true;
                                            });
                                          } else {
                                            setState(() {
                                              showcolor = false;
                                            });
                                          }
                                        },
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                            RegExp(
                                                r'[^\s]+'), // Disallows whitespace (spaces, tabs, newlines)
                                          ),
                                        ],
                                      ),
                                      // const Spacer(),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 15, bottom: 5, top: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            backbutton(context),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            CustomButton(
                                              onPressed: () {
                                                handlePasswordResetSubmission(
                                                  context: context,
                                                  userIdController:
                                                      usersidcontroller,
                                                  oldPasswordController:
                                                      oldpasswordcontroller,
                                                  newPasswordController:
                                                      newpasswordcontroller,
                                                  retypePasswordController:
                                                      retypepasswordcontroller,
                                                );
                                              },
                                              text: 'Reset Password',
                                              icon: Icons.key,
                                              fontSize: FontSizes.body(context),
                                              backgroundColor:
                                                  Provider.of<ColorNotifier>(
                                                          context,
                                                          listen: false)
                                                      .selectedColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                          ),
                        ],
                      ),
                    ),

                  // Mobile/tablet layout------------------------------------------------------------------------------------

                  if (screenWidth < 1200)
                    Column(
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(30),
                            child: Container(
                              width: 330,
                              //height: 458,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(0),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 40,
                                    color: Colors.grey.shade50,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Image.network(
                                            NetworkImageConstants
                                                .hospitalHeader,
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10, right: 10, bottom: 4, top: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Reset Password',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey.shade600,
                                              fontSize:
                                                  FontSizes.heading(context)),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Icon(
                                          Icons.key,
                                          size: 22,
                                          color: Colors.blueGrey.shade600,
                                        ),
                                      ],
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: Text(
                                      'User Id:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context),
                                          color: Colors.blueGrey.shade700),
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: CustomTextField(
                                      focusNode: useridfocusnode,
                                      onSubmitted: (_) {
                                        FocusScope.of(context)
                                            .requestFocus(oldPasswordfocusnode);
                                      },
                                      controller: usersidcontroller,
                                      prefixIcon: Icons.person,
                                      label: 'Enter your User Id',
                                      labelColor: Colors.grey,
                                      height: 38,
                                      // Or your desired formatters
                                      forceUpperCase: false,
                                      inputFormatters: [
                                        OnlyDigitsFormatter(),
                                      ],
                                    ),
                                  ),

                                  //----------------------------------------------------------------------------------------
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: Text(
                                      'Old Password :',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context),
                                          color: Colors.blueGrey.shade700),
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: CustomTextField(
                                      focusNode: oldPasswordfocusnode,
                                      onSubmitted: (_) {
                                        FocusScope.of(context)
                                            .requestFocus(newpasswordfocusnode);
                                      },
                                      controller: oldpasswordcontroller,
                                      prefixIcon: Icons.lock_person,
                                      label: 'Enter your old password',
                                      labelColor: Colors.grey,
                                      height: 38,
                                      // Or your desired formatters
                                      forceUpperCase: false,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'.*')), // allows everything
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: Text(
                                      'New Password :',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context),
                                          color: showcolor
                                              ? Colors.red
                                              : Colors.blueGrey.shade700),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: CustomTextField(
                                      controller: newpasswordcontroller,
                                      focusNode: newpasswordfocusnode,
                                      onSubmitted: (_) {
                                        FocusScope.of(context).requestFocus(
                                            confirmpasswordfocusnode);
                                      },
                                      prefixIcon: Icons.lock,
                                      prefixiconcolor: showcolor
                                          ? Colors.red
                                          : Provider.of<ColorNotifier>(context,
                                                  listen: false)
                                              .selectedColor,
                                      label: 'Enter your New password',
                                      isvalueisempty: showcolor ? true : false,
                                      labelColor:
                                          showcolor ? Colors.red : Colors.grey,
                                      obscureText: _obscureText1,
                                      suffixIcon: InkWell(
                                        onTap: _togglePasswordVisibility1,
                                        child: Icon(
                                          _obscureText1
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: Provider.of<ColorNotifier>(
                                                  context)
                                              .selectedColor,
                                        ),
                                      ),
                                      height: 38,
                                      textColor:
                                          showcolor ? Colors.red : Colors.black,
                                      forceUpperCase: false,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'.*')), // allows everything
                                      ],
                                      onChanged: (p0) {
                                        if (newpasswordcontroller.text.trim() !=
                                            retypepasswordcontroller.text
                                                .trim()) {
                                          setState(() {
                                            showcolor = true;
                                          });
                                        } else {
                                          setState(() {
                                            showcolor = false;
                                          });
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: Text(
                                      'Confirm Password :',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: FontSizes.body(context),
                                          color: showcolor
                                              ? Colors.red
                                              : Colors.blueGrey.shade700),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 8),
                                    child: CustomTextField(
                                      controller: retypepasswordcontroller,
                                      focusNode: confirmpasswordfocusnode,
                                      onSubmitted: (_) {
                                        handlePasswordResetSubmission(
                                          context: context,
                                          userIdController: usersidcontroller,
                                          oldPasswordController:
                                              oldpasswordcontroller,
                                          newPasswordController:
                                              newpasswordcontroller,
                                          retypePasswordController:
                                              retypepasswordcontroller,
                                        );
                                      },
                                      prefixIcon: Icons.lock,
                                      label: 'Confirm your password',
                                      obscureText: _obscureText,
                                      suffixIcon: InkWell(
                                        onTap: _togglePasswordVisibility,
                                        child: Icon(
                                          _obscureText
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: Provider.of<ColorNotifier>(
                                                  context)
                                              .selectedColor,
                                        ),
                                      ),
                                      isvalueisempty: showcolor ? true : false,
                                      prefixiconcolor: showcolor
                                          ? Colors.red
                                          : Provider.of<ColorNotifier>(context,
                                                  listen: false)
                                              .selectedColor,
                                      labelColor:
                                          showcolor ? Colors.red : Colors.grey,
                                      height: 38,
                                      textColor:
                                          showcolor ? Colors.red : Colors.black,
                                      forceUpperCase: false,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'.*')), // allows everything
                                      ],
                                      onChanged: (p0) {
                                        if (newpasswordcontroller.text.trim() !=
                                            retypepasswordcontroller.text
                                                .trim()) {
                                          setState(() {
                                            showcolor = true;
                                          });
                                        } else {
                                          setState(() {
                                            showcolor = false;
                                          });
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15, bottom: 2, top: 3, right: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        backbutton(context),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        CustomButton(
                                          onPressed: () {
                                            handlePasswordResetSubmission(
                                              context: context,
                                              userIdController:
                                                  usersidcontroller,
                                              oldPasswordController:
                                                  oldpasswordcontroller,
                                              newPasswordController:
                                                  newpasswordcontroller,
                                              retypePasswordController:
                                                  retypepasswordcontroller,
                                            );
                                          },
                                          text: 'Reset Password',
                                          icon: Icons.key,
                                          fontSize: FontSizes.body(context),
                                          backgroundColor:
                                              Provider.of<ColorNotifier>(
                                                      context,
                                                      listen: false)
                                                  .selectedColor,
                                        ),
                                      ],
                                    ),
                                  ),

                                  Container(
                                    height: 40,
                                    color: Colors.grey.shade50,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Image.network(
                                            NetworkImageConstants
                                                .hospitalFooter,
                                            fit: BoxFit.fill,
                                            errorBuilder:
                                                ImageHelpers.errorBuilder,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              // Add your child widgets here inside the container if needed
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
