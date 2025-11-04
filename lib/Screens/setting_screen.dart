import 'package:firefly/Screens/Auth/change_pass_screen.dart';
import 'package:firefly/Screens/attended_events.dart';
import 'package:firefly/Screens/block_users_screen.dart';
import 'package:firefly/Screens/change_password_screen.dart';
import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/Screens/enable_location_screen.dart';
import 'package:firefly/Screens/invitation_screen.dart';
import 'package:firefly/Screens/joined_events.dart';
import 'package:firefly/Screens/my_events_screen.dart';
import 'package:firefly/Screens/notification_screen.dart';
import 'package:firefly/Screens/payment_history_screen.dart';
import 'package:firefly/Screens/payment_method_screen.dart';
import 'package:firefly/Screens/privacy_policy.dart';
import 'package:firefly/Screens/terms_conditions.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:flutter/cupertino.dart';
// import 'dart:ui' as ui;

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final bottomController = Get.put(NavigatorController());
  bool myBool = false;
  bool myBool2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 100.h,
          backgroundColor: Color(0xffF9FFFF),
          surfaceTintColor: Color(0xffF9FFFF),
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: SvgPicture.asset(
                AppAssets.backButton,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
          title: Text(
            "Settings",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w500),
          ),
          centerTitle: true,
        ),
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
            child: Column(children: [
          Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      AppAssets.notificationSetting,
                      // height: 20.h,
                    ),
                    12.w.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        Get.to(() => NotificationScreen());
                      },
                      child: Text(
                        "Notifications",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.h,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: -2.r,
                            blurRadius: 25.r,
                            offset: Offset(4.r, 4.r),
                            color: Colors.grey.withOpacity(0.2.r),
                          )
                        ],
                      ),
                      child: Transform.scale(
                        scale: 0.8.r,
                        child: CupertinoSwitch(
                          thumbColor: myBool2 ? Colors.teal : Colors.grey,
                          trackColor: Colors.white,
                          activeColor: Colors.white,
                          value: myBool2,
                          onChanged: (v) {
                            setState(
                              () {
                                myBool2 = v;
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ).paddingOnly(left: 32.w, bottom: 16.h, top: 10.h, right: 14.w),
            GradientDividerWidget(),
            // 0.010.sh.verticalSpace,
            // 10.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      AppAssets.locationSetting,
                      // height: 20.h,
                    ),
                    12.w.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        Get.to(() => EnableLocationScreen());
                      },
                      child: Text(
                        "Location",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.h,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: -2.r,
                            blurRadius: 25.r,
                            offset: Offset(4.r, 4.r),
                            color: Colors.grey.withOpacity(0.2.r),
                          )
                        ],
                      ),
                      child: Transform.scale(
                        scale: 0.8.r,
                        child: CupertinoSwitch(
                          thumbColor: myBool ? Colors.teal : Colors.grey,
                          trackColor: Colors.white,
                          activeColor: Colors.white,
                          value: myBool,
                          onChanged: (v) {
                            setState(
                              () {
                                myBool = v;
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ).paddingOnly(left: 32.w, bottom: 10.h, top: 10.h, right: 14.w),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.termsIcon,
              ontap: () {
                // bottomController.setCurrentBottom(4);
                // Get.back();
                // Get.to(() => NavigatorPage());
                Get.to(() => TermsandConditions());
              },
              title: "Terms & Conditions",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.locationSetting,
              ontap: () {
                Get.to(() => PrivacyPolicy());
              },
              title: "Privacy Policy",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.lockIcon,
              ontap: () {
                Get.to(() => ChangePassword());
                // Get.to(() => NavigatorPage());
              },
              title: "Change Password",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.paymentSetting,
              ontap: () {
                Get.to(() => PaymentMethodScreen());

                // Get.to(() => NavigatorPage());
              },
              title: "Payment Method",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.blockIcon,
              ontap: () {
                // bottomController.setCurrentBottom(4);
                // Get.back();
                Get.to(() => BlockedUserScreen());
              },
              title: "Blocked Users",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.blockIcon,
              ontap: () {
                // bottomController.setCurrentBottom(4);
                // Get.back();
                // Get.to(() => NavigatorPage());
              },
              title: "Reported Events",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
            SettingTileWidget(
              icon: AppAssets.deleteIcon,
              ontap: () {
                // bottomController.setCurrentBottom(4);
                // Get.back();
                // Get.to(() => NavigatorPage());
              },
              title: "Delete Account",
            ).paddingOnly(left: 32.w, bottom: 18.h, top: 20.h),
            GradientDividerWidget(),
          ])
        ])));
  }
}

class SettingTileWidget extends StatelessWidget {
  final String title, icon;
  final VoidCallback ontap;
  const SettingTileWidget({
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(icon),
              16.w.horizontalSpace,
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.h,
                ),
              ),
            ],
          ),
          SvgPicture.asset(AppAssets.rightArrow).paddingOnly(right: 30.w),
        ],
      ),
    );
  }
}
