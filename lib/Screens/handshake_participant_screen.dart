import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/app_assets.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HandshakeParticipantScreen extends StatelessWidget {
  HandshakeParticipantScreen({super.key});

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
            SizedBox(
              height: Get.height * 0.96.h,
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: ((context, index) {
                    return ParticipantsListileWidget(
                      age: "23 Years Old",
                      icon: AppAssets.filledHandshakeIcon,
                      name: "Benjamin Powell",
                      profileImg: AppAssets.profileImage,
                      time: "56min ago",
                    );
                  })),
            ),
            // 60.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}
