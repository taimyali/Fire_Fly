import 'package:firefly/Screens/edit_profile_screen.dart';
import 'package:firefly/Screens/flag_participants_screen.dart';
import 'package:firefly/Screens/handshake_participant_screen.dart';
import 'package:firefly/Screens/heart_participant_screen.dart';
import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/profile_widget.dart';
import 'package:badges/badges.dart' as badges;

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffF9FFFF),
        appBar: AppBar(
          toolbarHeight: 100.h,
          backgroundColor: Color(0xffF9FFFF),
          surfaceTintColor: Color(0xffF9FFFF),
          leading: GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: const Image(image: AssetImage(AppAssets.drawerimage))),
          actions: [
            GestureDetector(
                onTap: () {}, child: Image.asset(AppAssets.calendarButton)),
            //! NEED TO CHANGE THIS AFTER

            GestureDetector(
                onTap: () {}, child: Image.asset(AppAssets.settingsButton))
          ],
          title: Text(
            "My Profile",
            style: TextStyle(color: Color(0xff00050B), fontSize: 18.h),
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
                      // height: 915.43.h,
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
                            padding: EdgeInsets.symmetric(
                                horizontal: 70.w, vertical: 12.h),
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
                          GestureDetector(
                            onTap: () {
                              Get.to(() => EditProfileScreen());
                            },
                            child: Container(
                              width: 119.w,
                              height: 56.h,
                              decoration: ShapeDecoration(
                                gradient: AppColors.secondryGradient,

                                // const LinearGradient(
                                //   begin: Alignment(0.50, -0.86),
                                //   end: Alignment(-0.5, 0.86),
                                //   colors: [
                                //     Color(0xFF092866),
                                //     Color(0xFF188F8C),
                                //     Color(0xFF22BE3E)
                                //   ],
                                // ),

                                // color: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                shadows: const [
                                  BoxShadow(
                                    color: Color(0x2D000000),
                                    blurRadius: 16,
                                    offset: Offset(8, 8),
                                    spreadRadius: 0,
                                  )
                                ],
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Edit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w800,
                                        height: 0.06,
                                      ),
                                    ),
                                    5.w.horizontalSpace,
                                    Image(
                                      image: AssetImage(
                                        AppAssets.editIcon,
                                      ),
                                      color: Colors.white,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          40.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 167.w,
                                height: 101.h,
                                decoration: ShapeDecoration(
                                  gradient: AppColors.secondryGradient,

                                  // color: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x2D000000),
                                      blurRadius: 16,
                                      offset: Offset(8, 8),
                                      spreadRadius: 0,
                                    )
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    10.h.verticalSpace,
                                    Text(
                                      "Attended\n  Events",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        // height: 0.06,
                                      ),
                                    ),
                                    Text(
                                      "50",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24.sp,
                                        fontWeight: FontWeight.w800,
                                        // height: 0.06,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 167.w,
                                height: 101.h,
                                decoration: ShapeDecoration(
                                  gradient: AppColors.secondryGradient,

                                  // color: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x2D000000),
                                      blurRadius: 16,
                                      offset: Offset(8, 8),
                                      spreadRadius: 0,
                                    )
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    10.h.verticalSpace,
                                    Text(
                                      "   My\nEvents",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        // height: 0.06,
                                      ),
                                    ),
                                    Text(
                                      "50",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24.sp,
                                        fontWeight: FontWeight.w800,
                                        // height: 0.06,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 20.w),
                          16.h.verticalSpace,
                          Container(
                            height: 85.h,
                            width: 318.w,
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey
                                        .withOpacity(0.2), // Shadow color
                                    spreadRadius: 5, // Spread radius
                                    blurRadius: 7, // Blur radius
                                    offset:
                                        Offset(0, 3), // Offset of the shadow
                                  ),
                                ],
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.r)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                badges.Badge(
                                  badgeStyle: badges.BadgeStyle(
                                      badgeColor: Colors.black),
                                  position: badges.BadgePosition.custom(
                                    start: 20.w,
                                    bottom: -10.h,
                                  ),
                                  badgeContent: Text(
                                    "9",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  child: GestureDetector(
                                      onTap: () {
                                        Get.to(() => StarParticipantScreen());
                                      },
                                      child:
                                          SvgPicture.asset(AppAssets.starIcon)),
                                ),
                                badges.Badge(
                                    badgeStyle: badges.BadgeStyle(
                                        badgeColor: Colors.black),
                                    position: badges.BadgePosition.custom(
                                      start: 20.w,
                                      bottom: -10.h,
                                    ),
                                    badgeContent: Text(
                                      "9",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    child: GestureDetector(
                                        onTap: () {
                                          Get.to(
                                              () => HeartParticipantScreen());
                                        },
                                        child: SvgPicture.asset(
                                            AppAssets.heartIcon))),
                                badges.Badge(
                                    badgeStyle: badges.BadgeStyle(
                                        badgeColor: Colors.black),
                                    position: badges.BadgePosition.custom(
                                      start: 20.w,
                                      bottom: -10.h,
                                    ),
                                    badgeContent: Text(
                                      "9",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        Get.to(
                                            () => HandshakeParticipantScreen());
                                      },
                                      child: SvgPicture.asset(
                                          AppAssets.handShakeIcon),
                                    )),
                                badges.Badge(
                                    badgeStyle: badges.BadgeStyle(
                                        badgeColor: Colors.black),
                                    position: badges.BadgePosition.custom(
                                      start: 20.w,
                                      bottom: -10.h,
                                    ),
                                    badgeContent: Text(
                                      "9",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    child: GestureDetector(
                                        onTap: () {
                                          Get.to(() => FlagParticipantScreen());
                                        },
                                        child: Image.asset(AppAssets.flagIcon)))
                              ],
                            ).paddingSymmetric(horizontal: 40.w),
                          ),
                          16.h.verticalSpace,
                          DetailTileWidget(
                            title: "Name:",
                            value: "Ivan Smith",
                          ),
                          DetailTileWidget(
                            title: "Age:",
                            value: "52",
                          ),
                          DetailTileWidget(
                            title: "Email:",
                            value: "abc@gmail.com",
                          ),
                          DetailTileWidget(
                            title: "Phone Number:",
                            value: "+123 12345678",
                          ),
                          DetailTileWidget(
                            title: "Gender:",
                            value: "Male",
                          ),
                          DetailTileWidget(
                            title: "Location:",
                            value: "London, Uk",
                          ),
                        ],
                      ),
                    ),
                  ),
                  90.h.verticalSpace,
                ]).paddingOnly(bottom: 30.h),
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

class SubProfileImageWidget extends StatelessWidget {
  const SubProfileImageWidget({
    super.key,
    required this.image,
  });
  final String image;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundImage: AssetImage(AppAssets.imageFrame),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(80.r),
          child: Image.asset(
            image,
            height: Get.height * 0.055,
            fit: BoxFit.cover,
          )),
      // backgroundImage: AssetImage(AppAssets.profileImage),
      radius: 30.r,
    );
  }
}
