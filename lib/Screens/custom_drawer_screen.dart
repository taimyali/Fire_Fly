import 'package:firefly/Screens/attended_events.dart';
import 'package:firefly/Screens/invitation_screen.dart';
import 'package:firefly/Screens/joined_events.dart';
import 'package:firefly/Screens/my_events_screen.dart';
import 'package:firefly/Screens/navigator_page.dart';
import 'package:firefly/Screens/payment_history_screen.dart';
import 'package:firefly/Screens/setting_screen.dart';
import 'package:firefly/resources/app_assets.dart';
import 'package:firefly/resources/app_colors.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/bottom_sheets_widgets.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'dart:ui' as ui;

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  final bottomController = Get.put(NavigatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 150.w),
                  child: CircleAvatar(
                    backgroundColor: AppColors.backgroundColor,
                    backgroundImage: AssetImage(AppAssets.drawerImgBg),
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(150.r),
                        child: Image.asset(
                          AppAssets.drawerProfileImg,
                          // height: 255.h,
                        )),
                    // backgroundImage: AssetImage(AppAssets.profileImage),
                    radius: 70.r,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image(image: AssetImage(AppAssets.drawerCloseIcon))
                      .paddingOnly(left: 60.w, bottom: 40.h),
                ),
              ],
            ),
            12.h.verticalSpace,
            Text(
              "James William",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.h,
                  fontFamily: "Rubik"),
            ),
            3.h.verticalSpace,
            Text(
              "jameswilliam112@gmail.com",
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.h,
                  fontFamily: "Rubik"),
            ),
            // 16.h.verticalSpace,

            Column(
              children: [
                DrawerTileWidget(
                  icon: AppAssets.home,
                  ontap: () {
                    bottomController.setCurrentBottom(4);
                    Get.back();
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Home",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.drawerCalendar,
                  ontap: () {
                    Get.to(() => MyEventsScreen());
                    // Get.to(() => NavigatorPage());
                  },
                  title: "My Events",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.event,
                  ontap: () {
                    Get.to(() => JoinedEventsScreen());
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Joined Events",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.drawerCalendar,
                  ontap: () {
                    Get.to(() => AttendedEventsScreen());

                    // Get.to(() => NavigatorPage());
                  },
                  title: "Attended Events",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.star,
                  ontap: () {
                    bottomController.setCurrentBottom(4);
                    Get.back();
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Ratings & Reviews",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.firefly,
                  ontap: () {
                    bottomController.setCurrentBottom(4);
                    Get.back();
                    // Get.to(() => NavigatorPage());
                  },
                  title: "My FireFly",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.profile,
                  ontap: () {
                    bottomController.setCurrentBottom(4);
                    Get.back();
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Profile",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.chats,
                  ontap: () {
                    bottomController.setCurrentBottom(3);
                    Get.back();
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Chats",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.invitation,
                  ontap: () {
                    Get.to(() => InvitationScreen());
// Get.to(() => NavigatorPage());
                  },
                  title: "Invitations",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.payment,
                  ontap: () {
                    Get.to(() => PaymentHistoryScreen());
                    // Get.to(() => NavigatorPage());
                  },
                  title: "Payment History",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
                DrawerTileWidget(
                  icon: AppAssets.setting,
                  ontap: () {
                    // bottomController.setCurrentBottom(4);
                    // Get.back();
                    Get.to(() => SettingScreen());
                  },
                  title: "Settings",
                ).paddingOnly(left: 32.w, bottom: 10.h, top: 15.h),
                GradientDividerWidget(),
              ],
            ),

            20.h.verticalSpace,
            GestureDetector(
              onTap: () {
                logoutBottomBar(
                    context,
                    "Logout",
                    "Are you sure you want\nto logout?",
                    "Cancel",
                    "Logout", () {
                  Get.back();
                }, () {
                  Get.to(() => LoginScreen());
                });
              },
              child: Container(
                width: 268.w,
                height: 56.h,
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: const Alignment(-0.30, -0.99),
                    end: const Alignment(0.99, 0.20),
                    colors: [
                      const Color(0xFF092866),
                      const Color(0xFF188F8C).withOpacity(0.8),
                      const Color(0xFF22BE3E)
                    ],
                  ),

                  // color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  shadows: const [
                    BoxShadow(
                      color: Color(0x2D000000),
                      blurRadius: 50,
                      offset: Offset(8, 8),
                      spreadRadius: 0,
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      height: 30.h,
                      AppAssets.logoutIcon,
                      fit: BoxFit.fitHeight,
                    ),
                    8.w.horizontalSpace,
                    Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          height: 0.06,
                        ),
                      ),
                    ),
                  ],
                ),
              ).paddingOnly(right: 90.w),
            ),
          ],
        ),
      ),
    );
  }
}

class GradientDividerWidget extends StatelessWidget {
  const GradientDividerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1, // Adjust the height of the divider
      width: 360.w, // Adjust the width of the divider
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xffCFCFCF),
            Color(0xffCFCFCF).withOpacity(0.1),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }
}

class DrawerTileWidget extends StatelessWidget {
  final String title, icon;
  final VoidCallback ontap;
  const DrawerTileWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Row(
        children: [
          SvgPicture.asset(icon),
          16.w.horizontalSpace,
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16.h,
            ),
          )
        ],
      ),
    );
  }
}

class BlurredDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50, // Adjust height as needed
      child: Stack(
        children: [
          Divider(
            color: Colors.black, // Change color as needed
            thickness: 1, // Change thickness as needed
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
