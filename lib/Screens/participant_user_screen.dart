import 'dart:ui';

import 'package:firefly/Screens/edit_profile_screen.dart';
import 'package:firefly/Screens/flag_participants_screen.dart';
import 'package:firefly/Screens/handshake_participant_screen.dart';
import 'package:firefly/Screens/heart_participant_screen.dart';
import 'package:firefly/Screens/profile_screen.dart';
import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:badges/badges.dart' as badges;

class ParticipantsUserScreen extends StatefulWidget {
  const ParticipantsUserScreen({super.key});

  @override
  State<ParticipantsUserScreen> createState() => _ParticipantsUserScreenState();
}

class _ParticipantsUserScreenState extends State<ParticipantsUserScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffF9FFFF),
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
            "Participant User",
            style: TextStyle(color: Colors.black, fontSize: 18.h),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
            child: Stack(
          children: [
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  90.h.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Container(
                      height: 1020.h,
                      width: Get.width,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.grey.withOpacity(0.2), // Shadow color
                              spreadRadius: 5, // Spread radius
                              blurRadius: 7, // Blur radius
                              offset: Offset(0, 3), // Offset of the shadow
                            ),
                          ],
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50.r),
                              topRight: Radius.circular(50.r))),
                      child: Column(
                        children: [
                          230.h.verticalSpace,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 70.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SubProfileImageWidget(
                                  image: AppAssets.profileImage,
                                ),
                                SubProfileImageWidget(
                                  image: AppAssets.profileImage2,
                                ),
                                SubProfileImageWidget(
                                  image: AppAssets.profileImage,
                                ),
                                SubProfileImageWidget(
                                  image: AppAssets.profileImage2,
                                ),
                              ],
                            ),
                          ),
                          16.h.verticalSpace,
                          Row(
                            children: [
                              Image.asset(AppAssets.tickedCalendar),
                              3.w.horizontalSpace,
                              Text(
                                "Attended Events 50",
                                style: TextStyle(
                                    color: Color(0xff00050B), fontSize: 16.h),
                              ),
                              26.w.horizontalSpace,
                              Image.asset(AppAssets.calendar),
                              3.w.horizontalSpace,
                              Text(
                                "Event Host 50",
                                style: TextStyle(
                                    color: Color(0xff00050B), fontSize: 16.h),
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 20.w),
                          24.h.verticalSpace,
                          DetailTileWidget(
                            title: "Name:",
                            value: "Ivan Smith",
                          ),
                          DetailTileWidget(
                            title: "Age:",
                            value: "52",
                          ),
                          DetailTileWidget(
                            title: "Location:",
                            value: "London, Uk",
                          ),
                          39.h.verticalSpace,
                          Container(
                            height: 85.h,
                            width: 318.w,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.r)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                    onTap: () {
                                      Get.to(() => StarParticipantScreen());
                                    },
                                    child:
                                        SvgPicture.asset(AppAssets.starIcon)),
                                GestureDetector(
                                    onTap: () {
                                      Get.to(() => HeartParticipantScreen());
                                    },
                                    child:
                                        SvgPicture.asset(AppAssets.heartIcon)),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => HandshakeParticipantScreen());
                                  },
                                  child:
                                      SvgPicture.asset(AppAssets.handShakeIcon),
                                ),
                                GestureDetector(
                                    onTap: () {
                                      Get.to(() => FlagParticipantScreen());
                                    },
                                    child: Image.asset(AppAssets.flagIcon))
                              ],
                            ).paddingSymmetric(horizontal: 40.w),
                          ),
                          30.h.verticalSpace,
                          badges.Badge(
                            badgeStyle:
                                badges.BadgeStyle(badgeColor: Colors.black),
                            position: badges.BadgePosition.custom(
                              start: 20.w,
                              bottom: -13.h,
                            ),
                            badgeContent: Text(
                              "9",
                              style: TextStyle(color: Colors.white),
                            ),
                            child: Container(
                              clipBehavior: Clip.none,
                              height: 60.h,
                              width: 60.w,
                              decoration: BoxDecoration(
                                  color:
                                      Colors.blueGrey.shade100.withOpacity(0.3),
                                  shape: BoxShape.circle),
                              child: Image.asset(
                                AppAssets.filledStarIcon,
                                height: 30.h,
                                width: 30.w,
                              ),
                            ),
                          ),
                          16.h.verticalSpace,
                          Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              // borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xff9B222F).withOpacity(0.1),
                                  spreadRadius: 5,
                                  blurRadius: 50,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 4),
                                child: Image.asset(
                                  AppAssets.fireFlyLogo,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              badges.Badge(
                                badgeStyle:
                                    badges.BadgeStyle(badgeColor: Colors.black),
                                position: badges.BadgePosition.custom(
                                  start: 20.w,
                                  bottom: -13.h,
                                ),
                                badgeContent: Text(
                                  "9",
                                  style: TextStyle(color: Colors.white),
                                ),
                                child: Container(
                                  clipBehavior: Clip.none,
                                  height: 60.h,
                                  width: 60.w,
                                  decoration: BoxDecoration(
                                      color: Colors.blueGrey.shade100
                                          .withOpacity(0.3),
                                      shape: BoxShape.circle),
                                  child: Image.asset(
                                    AppAssets.filledHeartIcon,
                                    height: 30.h,
                                    width: 30.w,
                                  ),
                                ),
                              ),
                              Image(image: AssetImage(AppAssets.indicatorIcon)),
                              badges.Badge(
                                badgeStyle:
                                    badges.BadgeStyle(badgeColor: Colors.black),
                                position: badges.BadgePosition.custom(
                                  start: 20.w,
                                  bottom: -13.h,
                                ),
                                badgeContent: Text(
                                  "9",
                                  style: TextStyle(color: Colors.white),
                                ),
                                child: Container(
                                  clipBehavior: Clip.none,
                                  height: 60.h,
                                  width: 60.w,
                                  decoration: BoxDecoration(
                                      color: Colors.blueGrey.shade100
                                          .withOpacity(0.3),
                                      shape: BoxShape.circle),
                                  child: Image.asset(
                                    AppAssets.filledHandshakeIcon,
                                    height: 30.h,
                                    width: 30.w,
                                  ),
                                ),
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 50.w)
                        ],
                      ),
                    ).paddingOnly(bottom: 25.h),
                  )
                ]),
            Positioned(
              right: 0.20.sw,
              top: -10,
              child: CircleAvatar(
                backgroundImage: AssetImage(AppAssets.imageBackground),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(150.r),
                    child: Image.asset(
                      AppAssets.profileImage,
                      // height: 255.h,
                    )),
                // backgroundImage: AssetImage(AppAssets.profileImage),
                radius: 140.r,
              ),
            ),
          ],
        )));
  }
}

class DetailTileWidget extends StatelessWidget {
  final String title;
  final String value;
  const DetailTileWidget({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16.h,
                    fontWeight: FontWeight.w500),
              ),
              Text(
                value,
                style: TextStyle(
                    color: Color(0xff64696C),
                    fontSize: 14.h,
                    fontWeight: FontWeight.w400),
              )
            ],
          ).paddingSymmetric(horizontal: 20.w),
          Divider(
            color: Color(0xffCFCFCF),
            thickness: 1.h,
            indent: 20.w,
            endIndent: 20.w,
          )
        ],
      ),
    );
  }
}
