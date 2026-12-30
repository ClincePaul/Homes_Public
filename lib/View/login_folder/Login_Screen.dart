import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:homes/Controllers/login_screen_controller.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/Appbars/customAppbar.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:homes/View/login_folder/ChangePassword_Folder/Change_Password_Screen.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';
import 'package:homes/utils/input_formaters/digit_only_formater.dart';
import 'package:homes/utils/textfield_validators/textfield_validator.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  final bool section;

  const LoginPage({super.key, required this.section});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  final LoginPageController _controller = LoginPageController();
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ValueNotifier<bool> _loadingNotifier = ValueNotifier<bool>(false);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscureText = true;
  bool _isButtonEnabled = false;
  final FocusNode _passwordfocusnode = FocusNode();
  final FocusNode _Useridfocusnode = FocusNode();

    @override
  void initState() {
    super.initState();
    _userIdController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _Useridfocusnode.requestFocus();
    });
  }


  @override
  void dispose() {
      _userIdController.removeListener(_updateButtonState); // ← add this
   _passwordController.removeListener(_updateButtonState);
     _userIdController.dispose();
    _passwordController.dispose();
    _loadingNotifier.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _updateButtonState() {
    setState(() {
      _isButtonEnabled = _userIdController.text.isNotEmpty &&
          _passwordController.text.isNotEmpty;
    });
  }

  void handleLoginSubmission({
    required BuildContext context,
    required bool isButtonEnabled,
    required bool isLoading,
    required TextEditingController userIdController,
    required TextEditingController passwordController,
    required ValueNotifier<bool> loadingNotifier,
  }) {
    if (!isButtonEnabled || isLoading) return;
    // context.read<TimerService>().startTimer();
    loadingNotifier.value = true;
    _controller
        .login(
      context: context,
      userIdController: userIdController,
      passwordController: passwordController,
      loadingNotifier: loadingNotifier,
      currentversion: HTTPService.currentversion,
    )
        .then((_) {
      loadingNotifier.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showbaseButton: false,
        showcurrentversion: true,
      ),
      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  NetworkImageConstants.hospitalBgImage,
                ),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  const Color.fromARGB(255, 0, 33, 94).withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black
                  // ignore: deprecated_member_use
                  .withOpacity(0.4), // Semi-transparent black overlay
            ),
          ),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height *
                      0.75, // Max height constraint
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),

                    // Login Form
                    LayoutBuilder(
                      builder: (context, constraints) {
                        double containerWidth = constraints.maxWidth > 600
                            ? (constraints.maxWidth * 0.4).clamp(
                                400.0, 450.0) // For tablets (or larger devices)
                            : (constraints.maxWidth * 0.8).clamp(300.0, 400.0);

                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white, // Background color
                            borderRadius: BorderRadius.circular(0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Colors.white,
                                width: constraints.maxWidth > 600
                                    ? (constraints.maxWidth * 0.4).clamp(400.0,
                                        450.0) // For larger screens/tablets
                                    : (constraints.maxWidth * 0.8).clamp(
                                        300.0, 400.0), // For smaller screens
                                height: constraints.maxHeight > 600
                                    ? (constraints.maxHeight * 0.4).clamp(
                                        38.0, 45.0) // Height for larger devices
                                    : (constraints.maxHeight * 0.4).clamp(30.0,
                                        40.0), // Height for smaller devices

                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image.network(
                                        NetworkImageConstants
                                            .hospitalHeader, // Network image URL
                                        fit: BoxFit.fill,
                                         errorBuilder: ImageHelpers.errorBuilder,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                width: containerWidth,
                                padding: const EdgeInsets.only(top: 0),
                                child: ValueListenableBuilder<bool>(
                                  valueListenable: _loadingNotifier,
                                  builder: (context, isLoading, _) {
                                    return Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Form(
                                          autovalidateMode: AutovalidateMode
                                              .onUserInteraction,
                                          key: _formKey,
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                                left: 15,
                                                right: 15,
                                                top: 5,
                                                bottom: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              color:
                                                  // CoreConsts.kColorContainerL,
                                                  Colors.white,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                const SizedBox(
                                                  height: 5,
                                                ),
                                                const Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    'Log-in',
                                                    style: TextStyle(
                                                      fontSize:
                                                          18, // Size of the text
                                                      fontWeight: FontWeight
                                                          .bold, // Make the text bold
                                                      color: Color(
                                                          0xFF263238), // White text color
                                                      // Add spacing between letters

                                                      fontFamily:
                                                          'Roboto', // Use a custom font family if needed
                                                      decoration: TextDecoration
                                                          .none, // No underline or strikethrough
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                TextFormField(
                                                  focusNode: _Useridfocusnode,
                                                  onFieldSubmitted:
                                                      _passwordController
                                                              .text.isNotEmpty
                                                          ? (_) {
                                                              handleLoginSubmission(
                                                                context:
                                                                    context,
                                                                isButtonEnabled:
                                                                    _isButtonEnabled,
                                                                isLoading:
                                                                    isLoading,
                                                                userIdController:
                                                                    _userIdController,
                                                                passwordController:
                                                                    _passwordController,
                                                                loadingNotifier:
                                                                    _loadingNotifier,
                                                              );
                                                            }
                                                          : (_) {
                                                              FocusScope.of(
                                                                      context)
                                                                  .requestFocus(
                                                                      _passwordfocusnode);
                                                            },
                                                  controller: _userIdController,
                                                  decoration: InputDecoration(
                                                    prefixIcon: Icon(
                                                      Icons.person,
                                                      size: 28,
                                                      color: Provider.of<
                                                                  ColorNotifier>(
                                                              context)
                                                          .selectedColor,
                                                    ),
                                                    labelText: 'User Id',
                                                    labelStyle: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors
                                                            .blueGrey.shade800,
                                                        fontSize: 14),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                    ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Colors.blueGrey
                                                            .shade500, // Input border color
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                    ),
                                                    // Border when the input is focused
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Provider.of<
                                                                    ColorNotifier>(
                                                                context)
                                                            .selectedColor, // Focus border color
                                                        width: 1.5,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5),
                                                    ),
                                                    errorStyle: const TextStyle(
                                                        fontSize: 0),

                                                    contentPadding:
                                                        const EdgeInsets
                                                            .symmetric(
                                                      vertical:
                                                          8, // Adjust the vertical padding to make the field smaller
                                                      horizontal: 15,
                                                    ),
                                                    // Adjust padding inside the field
                                                  ),
                                                  validator: (value) =>
                                                      TextFieldValidator
                                                          .validateUserIdField(
                                                    value,
                                                  ),
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  inputFormatters: [
                                                    OnlyDigitsFormatter()
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 15,
                                                ),
                                                TextFormField(
                                                  onFieldSubmitted: (_) {
                                                    handleLoginSubmission(
                                                      context: context,
                                                      isButtonEnabled:
                                                          _isButtonEnabled,
                                                      isLoading: isLoading,
                                                      userIdController:
                                                          _userIdController,
                                                      passwordController:
                                                          _passwordController,
                                                      loadingNotifier:
                                                          _loadingNotifier,
                                                    );
                                                  },
                                                  controller:
                                                      _passwordController,
                                                  obscureText: _obscureText,
                                                  focusNode: _passwordfocusnode,
                                                  decoration: InputDecoration(
                                                      prefixIcon: Icon(
                                                        Icons.lock,
                                                        size: 28,
                                                        color: Provider.of<
                                                                    ColorNotifier>(
                                                                context)
                                                            .selectedColor,
                                                      ),
                                                      suffix: InkWell(
                                                        onTap:
                                                            _togglePasswordVisibility,
                                                        child: Icon(
                                                          _obscureText
                                                              ? Icons
                                                                  .visibility_off
                                                              : Icons
                                                                  .visibility,
                                                          color: Provider.of<
                                                                      ColorNotifier>(
                                                                  context)
                                                              .selectedColor,
                                                        ),
                                                      ),
                                                      labelText: 'Password',
                                                      labelStyle: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.blueGrey
                                                              .shade800,
                                                          fontSize: 14),
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        // borderSide:
                                                        //     BorderSide.none,
                                                      ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Colors.blueGrey
                                                              .shade500, // Input border color
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                      ),
                                                      errorStyle:
                                                          const TextStyle(
                                                              fontSize: 0),
                                                      // Border when the input is focused
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Provider.of<
                                                                      ColorNotifier>(
                                                                  context)
                                                              .selectedColor, // Focus border color
                                                          width: 1.5,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                      ),
                                                      contentPadding:
                                                          const EdgeInsets
                                                              .symmetric(
                                                        vertical:
                                                            8, // Adjust the vertical padding to make the field smaller
                                                        horizontal: 15,
                                                      )),
                                                  validator: (value) =>
                                                      TextFieldValidator
                                                          .validatePasswordField(
                                                              value),
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight
                                                        .bold, // Makes the text bold
                                                  ),
                                                ),
                                                const SizedBox(height: 12),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    if (_userIdController
                                                        .text.isNotEmpty)
                                                      TextButton(
                                                        style: TextButton
                                                            .styleFrom(
                                                          padding: EdgeInsets
                                                              .zero, // Removes default padding
                                                          minimumSize: const Size(
                                                              0,
                                                              0), // Ensures it doesn’t take up extra space
                                                          tapTargetSize:
                                                              MaterialTapTargetSize
                                                                  .shrinkWrap, // Shrinks touch target
                                                          visualDensity:
                                                              VisualDensity
                                                                  .compact, // Tightens layout
                                                        ),
                                                        onPressed: () {
                                                          FocusScope.of(context).unfocus();
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) =>
                                                                  ChangePassword(
                                                                userIdController:
                                                                    _userIdController,
                                                              ),
                                                            ),
                                                          ) .then((_) {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    _Useridfocusnode);

                                                          });
                                                        },
                                                        child: const Text(
                                                          'Change Password?',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 12,
                                                            color: Color(
                                                                0xFF455A64), // const-friendly color
                                                          ),
                                                        ),
                                                      ),
                                                    const Spacer(),
                                                    if (_isButtonEnabled)
                                                      CustomButton(
                                                        onPressed: () {
                                                           FocusScope.of(context).unfocus();
                                                          handleLoginSubmission(
                                                            context: context,
                                                            isButtonEnabled:
                                                                _isButtonEnabled,
                                                            isLoading:
                                                                isLoading,
                                                            userIdController:
                                                                _userIdController,
                                                            passwordController:
                                                                _passwordController,
                                                            loadingNotifier:
                                                                _loadingNotifier,
                                                          );
                                                        },
                                                        text: 'Login',
                                                        prefixicon: Icons.login,
                                                        fontSize:
                                                            FontSizes.body(
                                                                context),
                                                        backgroundColor: Provider
                                                                .of<ColorNotifier>(
                                                                    context)
                                                            .selectedColor,
                                                        // Custom background color
                                                        textColor: ColorConstants
                                                            .tintWhite, // Custom text color
                                                        padding: const EdgeInsets
                                                            .symmetric(
                                                            vertical: 5,
                                                            horizontal:
                                                                20), // Custom padding
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  3), // Custom border radius
                                                        ),
                                                      ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        if (isLoading)
                                          const CustomProgressIndicator(),
                                      ],
                                    );
                                  },
                                ),
                              ),

                              Container(
                                color: Colors.grey.shade50,
                                width: constraints.maxWidth > 600
                                    ? (constraints.maxWidth * 0.4).clamp(400.0,
                                        450.0) // For larger screens/tablets
                                    : (constraints.maxWidth * 0.8).clamp(
                                        300.0, 400.0), // For smaller screens
                                height: constraints.maxHeight > 600
                                    ? (constraints.maxHeight * 0.4).clamp(
                                        38.0, 45.0) // Height for larger devices
                                    : (constraints.maxHeight * 0.4).clamp(30.0,
                                        40.0), // Height for smaller devices
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image.network(
                                        NetworkImageConstants
                                            .hospitalFooter, // Network image URL
                                        fit: BoxFit
                                            .fill, // Ensures the image fits the width of the container
                                       errorBuilder: ImageHelpers.errorBuilder,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(3),
                    topRight: Radius.circular(3),
                  ),

                ),
                child: Container(
                  width: double.infinity,
                  height: 40,
                  color: Colors.white,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image(
                        image: AssetImage(CommonImages.jesconfooter),
                        fit: BoxFit.fill,
                      ),
                    ],
                  ),
                ),
              )
              ),

        ],
      ),
    );
  }
}
