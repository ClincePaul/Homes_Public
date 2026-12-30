import 'package:flutter/material.dart';
import 'package:homes/Controllers/help/help_contents_controller.dart';
import 'package:homes/Global_Widgets/Appbars/color_theme/color_theme.dart';
import 'package:homes/Global_Widgets/Appbars/help/dashboard_help_coordinator_sheet.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/Providers/Starting_Page_Provider.dart';
import 'package:homes/Services/Automatic_Logout_After_12_AM.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/network_image_constants.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/View/Base_Page.dart';
import 'package:homes/View/login_folder/Login_Screen.dart';
import 'package:homes/utils/image_error_builder/img_error_builder.dart';
import 'package:provider/provider.dart';

class CommonAppbar extends StatefulWidget implements PreferredSizeWidget {
  final String name;
  final String dept;
  final bool showActions;
  final bool showBackButton;
  final bool GobacktoBase;
  final bool showbaseButton;
  final bool showinfo;
  final VoidCallback? baseFunction;
  final LoginModel user;
  final bool gotohome;
  final int? optionCode;

  const CommonAppbar(
      {super.key,
      required this.name,
      required this.dept,
      this.showActions = true,
      this.showBackButton = false,
      this.showbaseButton = false,
      this.GobacktoBase = false,
      this.showinfo = false,
      this.baseFunction,
      this.gotohome = true,
      required this.user,
      this.optionCode});

  @override
  _CommonAppbarState createState() => _CommonAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CommonAppbarState extends State<CommonAppbar>
    with TickerProviderStateMixin {
  Color? colorValues;

  // List to track the checkbox state for each container
  List<bool> isCheckedList = [true, false, false, false, false, false];

  // List to store notifications
  List<String> notifications =
      List.generate(3, (index) => 'Notification ${index + 1}');

  void deleteNotification(int index) {
    setState(() {
      notifications
          .removeAt(index); // Remove the notification at the specified index
    });
  }

  @override
  Widget build(BuildContext context) {
    String? selectedFinancialyearname =
        context.watch<startingpageprovider>().selectedfinanacialyearname;
    String? selectedsectionname =
        context.watch<startingpageprovider>().selectedsectionname;

    double screenWidth = MediaQuery.of(context).size.width;

    double subfontsize = screenWidth < 600 ? 12 : 13;
    double iconSize =
        screenWidth < 600 ? 20 : 22; // Adjust icon size for small screens
    double imageSize = screenWidth < 600 ? 70 : 100;

    return AppBar(
      automaticallyImplyLeading: false, // Disable the default leading
      backgroundColor: Provider.of<ColorNotifier>(context).selectedColor,
      leadingWidth: 300,
      centerTitle: true,
      elevation: 5,
      leading: Row(
        children: [
          _buildLeading(context),
          Padding(
            padding: const EdgeInsets.only(left: 4, top: 3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: imageSize,
                  height: 25,
                  child: Image.network(
                    NetworkImageConstants.hospitalLogo,
                    fit: BoxFit.contain,
                    errorBuilder: ImageHelpers.errorBuilder,
                  ),
                ),
                SizedBox(
                  width: 250, // or use your leadingWidth minus padding/margins
                  child: Row(
                    children: [
                      Flexible(
                        flex: 2,
                        child: Text(
                          widget.name,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            letterSpacing: 1.5,
                            color: Colors.white,
                            fontSize: FontSizes.body(context) - 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                          flex: 1,
                          child: (widget.dept.isNotEmpty)
                              ? Text(
                                  ', ${widget.dept}',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: FontSizes.body(context) - 3,
                                  ),
                                )
                              : const SizedBox.shrink()),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 2,
                ),
                SizedBox(
                  width: 250,
                  child: Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: Text(
                          selectedsectionname ?? '',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            letterSpacing: 1.5,
                            color: Colors.white,
                            fontSize: FontSizes.body(context) - 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        flex: 2,
                        child: Text(
                          ', ${selectedFinancialyearname ?? ''} ',
                          overflow: TextOverflow.ellipsis, // ← This was missing
                          maxLines: 1, // ← This was missing
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: FontSizes.body(context) - 3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      actions: [
        Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Notification Icon with blinking circle
                  Stack(
                    clipBehavior: Clip
                        .none, // Ensure the badge goes outside the bounds of the icon
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.notifications,
                          color: ColorConstants.tintWhite,
                          size: iconSize,
                        ),
                      ),
                    ],
                  ),

                  PopupMenuTheme(
                    data: const PopupMenuThemeData(
                      color: ColorConstants.dialogueboxcolor,
                    ),
                    child: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'Option 2') {
                          showcolorthemeList(context);
                        } else if (value == 'Option 3' &&
                            widget.optionCode != null) {
                          final HelpContentsModel? helpData =
                              await HelpContentsController().fetchHelpContents(
                            optionCode: widget.optionCode!,
                            context: context,
                          );

                          if (helpData != null) {
                            showHelpContentsBottomSheet(
                                context: context,
                                helpData: helpData,
                                user: widget.user);
                          } else {
                            CoreConsts().showCustomSnackBar(
                              context: context,
                              showCloseIcon: true,
                              borderColor: ColorConstants.brightRed,
                              message: "Help Contents Unavailable",
                              subMessage: "Unable to load help contents at the moment. Please try again later",
                              color: Colors.red,
                              duration: 3,
                            );
                          }
                        } else if (value == 'Option 4') {
                          showLeaveWithoutConsultingDialog.show(
                            context: context,
                            confirmButtonColor: Colors.white,
                            headerBackgroundColor: Provider.of<ColorNotifier>(
                                    context,
                                    listen: false)
                                .selectedColor,
                            heading: 'Do you want to Logout?',
                            message:
                                'You will be signed out of your account and redirected to the login screen.',
                            cancelButtonText: 'No',
                            confirmButtonText: 'Log out',
                            confirmbuttontextcolor: Colors.grey.shade700,
                            cancelButtonTextcolor: Colors.white,
                            headingTextColor: Colors.white,
                            cancelbuttoncolor: Provider.of<ColorNotifier>(
                                    context,
                                    listen: false)
                                .selectedColor,
                            onConfirm: () {
                              resetMidnightTimerOnLogout();
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => const LoginPage(
                                    section: false,
                                  ),
                                ),
                                (route) => false,
                              );
                            },
                          );
                        }
                      },
                      icon: Icon(
                        Icons.sort,
                        color: ColorConstants.tintWhite,
                        size: iconSize,
                      ),
                      itemBuilder: (BuildContext context) {
                        return [
                          PopupMenuItem<String>(
                            value: 'Heading',
                            enabled: false,
                            child: Container(
                              alignment: Alignment.center,
                              width: screenWidth < 600 ? 150 : 155,
                              padding: const EdgeInsets.all(10),
                              child: Image.asset(
                                CommonImages.jesconlogo,
                                width: 120,
                                height: 34,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: 'Option 2',
                            child: Container(
                              width: screenWidth < 600 ? 150 : 155,
                              padding: const EdgeInsets.all(10),
                              color: const Color.fromARGB(255, 241, 246, 250),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.palette,
                                    size: 20,
                                    color: Provider.of<ColorNotifier>(context,
                                            listen: false)
                                        .selectedColor,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Color Theme',
                                    style: TextStyle(
                                        fontSize: subfontsize,
                                        color: ColorConstants.darkTextColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (widget.optionCode != null)
                            PopupMenuItem<String>(
                              value: 'Option 3',
                              child: Container(
                                width: screenWidth < 600 ? 150 : 155,
                                padding: const EdgeInsets.all(10),
                                color: const Color.fromARGB(255, 241, 246, 250),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.help_outline,
                                      size: 20,
                                      color: Provider.of<ColorNotifier>(context,
                                              listen: false)
                                          .selectedColor,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'Help',
                                      style: TextStyle(
                                          fontSize: subfontsize,
                                          color: ColorConstants.darkTextColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          PopupMenuItem<String>(
                            value: 'Option 4',
                            child: Container(
                              width: screenWidth < 600 ? 150 : 155,
                              padding: const EdgeInsets.all(10),
                              color: const Color.fromARGB(255, 241, 246, 250),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.power_settings_new,
                                    size: 20,
                                    color: Provider.of<ColorNotifier>(context,
                                            listen: false)
                                        .selectedColor,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Logout',
                                    style: TextStyle(
                                        fontSize: subfontsize,
                                        color: ColorConstants.darkTextColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ];
                      },
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height / 2,
                        maxWidth: screenWidth < 600 ? 150 : 155,
                      ),
                      offset: const Offset(0, 50),
                    ),
                  ),
                ],
              ),
            ),

            // Positioned(
            //   bottom: 5,
            //   right: 3,
            //   child: Text(
            //     'formattedTime',
            //     style: TextStyle(
            //       fontSize:9,
            //       fontWeight: FontWeight.bold,
            //       color: ColorConstants.dialogueboxcolor,
            //     ),
            //   ),
            // ),

            // const SizedBox(height: 2,),
          ],
        )
      ],
    );
  }

  Widget _buildLeading(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Set the icon size based on the screen width
    double iconSize = screenWidth < 600 ? 22 : 25;

    if (widget.showBackButton) {
      return CustomIconButton(
        onTap: () {
          Navigator.of(context).pop();
        },
        icon: Icons.reply,
        iconColor: Colors.white,
        iconSize: iconSize,
        buttonSize: 30,
      );
    }
    if (widget.GobacktoBase) {
      return CustomIconButton(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BasePage(
                  user: widget.user,
                  section: false,
                ),
              ));
        },
        icon: Icons.reply,
        iconColor: Colors.white,
        iconSize: iconSize,
        buttonSize: 30,
      );
    }

    if (widget.showbaseButton) {
      return CustomIconButton(
        onTap: () {
          widget.baseFunction?.call();
        },
        icon: Icons.reply,
        iconColor: Colors.white,
        iconSize: iconSize,
        buttonSize: 30,
      );
    }

    return const SizedBox
        .shrink(); // If showBackButton is false, return an empty widget
  }
}
