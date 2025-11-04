import 'package:firefly/Screens/participant_user_screen.dart';
import 'package:firefly/resources/app_assets.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StarParticipantScreen extends StatelessWidget {
  StarParticipantScreen({super.key});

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
          "Participants",
          style: TextStyle(color: Colors.black, fontSize: 18.h),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: ((context, index) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => ParticipantsUserScreen());
                    },
                    child: ParticipantsListileWidget(
                      age: "23 Years Old",
                      icon: AppAssets.filledStarIcon,
                      name: "Benjamin Powell",
                      profileImg: AppAssets.profileImage,
                      time: "56min ago",
                    ),
                  );
                }))
          ],
        ),
      ),
    );
  }
}

class ParticipantsListileWidget extends StatelessWidget {
  final String profileImg, name, age, time, icon;
  const ParticipantsListileWidget({
    super.key,
    required this.profileImg,
    required this.name,
    required this.age,
    required this.time,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
              radius: 30.r,
              backgroundImage: AssetImage(
                profileImg,
              )),
          title: Text(
            name,
            style: TextStyle(
                fontSize: 16.h,
                color: Color(0xff00050B),
                fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            age,
            style: TextStyle(
                fontSize: 12.h,
                color: Color(0xff00050B),
                fontWeight: FontWeight.w400),
          ),
          trailing: Column(
            children: [
              Text(
                time,
                style: TextStyle(
                    fontSize: 10.h,
                    color: Color(0xff00050B),
                    fontWeight: FontWeight.w400),
              ),
              8.h.verticalSpace,
              Image.asset(icon).paddingOnly(left: 17.w)
            ],
          ),
        ),
        Divider(
          thickness: 1.h,
          indent: 20.w,
          endIndent: 20.w,
          color: Color(0xffCFCFCF),
        ),
      ],
    );
  }
}
