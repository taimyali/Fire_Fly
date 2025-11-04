import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/my_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'package:flutter_svg/flutter_svg.dart';

void reportBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 504.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Report',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
                  ).paddingOnly(top: 15.h, left: 160.w),
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.closeIcon))
                ],
              ),
              Text(
                "Reason",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              MyDropdown(item: [
                "Male",
                "Female",
              ], hintText: "Abusive Language"),
              24.h.verticalSpace,
              Text(
                "Description",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                widthh: Get.width,
                maxlines: 6,
                isPassword: false,
                hint:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo efficitur neque.",
              ),
              48.h.verticalSpace,
              Center(
                  child: PrimaryButton(
                      title: "Submit", width: 268.w, isgradient: true))
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void successReportBottom(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 281.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Reported',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 50.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                "You have successfully reported\nthe User",
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              32.h.verticalSpace,
              Center(
                  child: PrimaryButton(
                      title: "Continue", width: 268.w, isgradient: true))
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void blockBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 336.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Block',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                "Are you sure\nyou want to block this\ncontact?",
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              8.h.verticalSpace,
              Text(
                "This contact will not be notified.",
                style: TextStyle(
                    fontSize: 16.h,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff64696C)),
              ),
              32.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryButton(
                      title: "Cancle", width: 183.w, isgradient: false),
                  16.w.horizontalSpace,
                  PrimaryButton(title: "Block", width: 183.w, isgradient: true),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void filterBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 551.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filters',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
                  ).paddingOnly(top: 15.h, left: 160.w),
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.closeIcon))
                ],
              ),
              Text(
                "Category",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              MyDropdown(item: [
                "Male",
                "Female",
              ], hintText: "Select"),
              24.h.verticalSpace,
              Text(
                "Location",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                  widthh: Get.width,
                  // maxlines: 6,
                  isPassword: false,
                  suffixIcon: Image.asset(AppAssets.greyLocIcon),
                  hint: "London"),
              24.h.verticalSpace,
              Text(
                "Date",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              MyDropdown(item: [
                "Male",
                "Female",
              ], hintText: "Select"),
              48.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: PrimaryButton(
                        title: "Reset", width: 183.w, isgradient: false),
                  ),
                  16.w.horizontalSpace,
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: PrimaryButton(
                          title: "Apply", width: 183.w, isgradient: true)),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void primaryBottomSheets(BuildContext context, String title, String subtitle,
    String BtnText, void Function()? ontap) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 293.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                subtitle,
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              // 8.h.verticalSpace,
              // Text(
              //   "This contact will not be notified.",
              //   style: TextStyle(
              //       fontSize: 16.h,
              //       fontWeight: FontWeight.w400,
              //       color: Color(0xff64696C)),
              // ),
              32.h.verticalSpace,
              GestureDetector(
                onTap: ontap,
                child: PrimaryButton(
                        title: BtnText, width: 268.w, isgradient: true)
                    .paddingSymmetric(horizontal: 9.w),
              )
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void leaveBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 314.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Center(child: SvgPicture.asset(AppAssets.bottom_bar_line)),
              Text(
                'Leave Group',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                "Are you sure you want to\nLeave this Group?",
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              8.h.verticalSpace,
              // Text(
              //   "This contact will not be notified.",
              //   style: TextStyle(
              //       fontSize: 16.h,
              //       fontWeight: FontWeight.w400,
              //       color: Color(0xff64696C)),
              // ),
              32.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryButton(
                      title: "Cancle", width: 183.w, isgradient: false),
                  16.w.horizontalSpace,
                  PrimaryButton(title: "Block", width: 183.w, isgradient: true),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void blockContactBottom(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 314.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Center(child: SvgPicture.asset(AppAssets.bottom_bar_line)),
              Text(
                textAlign: TextAlign.center,
                'Are you sure you want to\nblock this contact?',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
              ).paddingOnly(
                top: 70.h,
              ),
              32.h.verticalSpace,
              Text(
                "This contact will not be notified.",
                style: TextStyle(
                    fontSize: 16.h,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff64696C)),
              ),
              // Text(
              //   "This contact will not be notified.",
              //   style: TextStyle(
              //       fontSize: 16.h,
              //       fontWeight: FontWeight.w400,
              //       color: Color(0xff64696C)),
              // ),
              32.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryButton(
                      title: "Cancle", width: 183.w, isgradient: false),
                  16.w.horizontalSpace,
                  PrimaryButton(title: "Block", width: 183.w, isgradient: true),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void unblockBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 348.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Center(child: SvgPicture.asset(AppAssets.bottom_bar_line)),
              Text(
                'Unblock',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                "Are you sure you\n want to Unblock this\ncontact?",
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              8.h.verticalSpace,
              Text(
                "This contact will not be notified.",
                style: TextStyle(
                    fontSize: 16.h,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff64696C)),
              ),
              32.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryButton(title: "No", width: 183.w, isgradient: false),
                  16.w.horizontalSpace,
                  PrimaryButton(title: "Yes", width: 183.w, isgradient: true),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void commentsBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 463.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Comments',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
                  ).paddingOnly(top: 15.h, left: 160.w),
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.closeIcon))
                ],
              ),

              24.h.verticalSpace,
              Text(
                "Message",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                widthh: Get.width,
                maxlines: 8,
                isPassword: false,
                hint:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo efficitur neque.",
              ),
              48.h.verticalSpace,
              Center(
                  child: PrimaryButton(
                      title: "Submit", width: 268.w, isgradient: true))
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void invitedBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 304.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Center(child: SvgPicture.asset(AppAssets.bottom_bar_line)),
              Text(
                'Invited',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                "Invite has been sent\nsuccessfully",
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              // 8.h.verticalSpace,
              // Text(
              //   "This contact will not be notified.",
              //   style: TextStyle(
              //       fontSize: 16.h,
              //       fontWeight: FontWeight.w400,
              //       color: Color(0xff64696C)),
              // ),
              32.h.verticalSpace,
              PrimaryButton(title: "Go Back", width: 268.w, isgradient: true)
                  .paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void logoutBottomBar(BuildContext context, String title, String subtitle,
    String BtnText1, String BtnText2, Function()? onTap1, Function()? onTap2) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 292.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Center(child: SvgPicture.asset(AppAssets.bottom_bar_line)),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28.h),
              ).paddingOnly(
                top: 35.h,
              ),
              16.h.verticalSpace,
              Text(
                textAlign: TextAlign.center,
                subtitle,
                style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w600),
              ),
              // 8.h.verticalSpace,
              // Text(
              //   "This contact will not be notified.",
              //   style: TextStyle(
              //       fontSize: 16.h,
              //       fontWeight: FontWeight.w400,
              //       color: Color(0xff64696C)),
              // ),
              32.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onTap1,
                    child: PrimaryButton(
                        title: BtnText1, width: 183.w, isgradient: false),
                  ),
                  16.w.horizontalSpace,
                  GestureDetector(
                    onTap: onTap2,
                    child: PrimaryButton(
                        title: BtnText2, width: 183.w, isgradient: true),
                  ),
                ],
              ).paddingSymmetric(horizontal: 9.w)
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}

void shareBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 434.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  160.w.horizontalSpace,
                  Center(
                      child: SvgPicture.asset(AppAssets.bottom_bar_line)
                          .paddingOnly(bottom: 20.h)),
                  90.w.horizontalSpace,
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.closeIcon))
                ],
              ),
              Center(
                child: Text(
                  'Share',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
                ),
              ),
              24.h.verticalSpace,
              Center(
                child: Text(
                  "Share to your friend by using these",
                  style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                ).paddingOnly(left: 15.w),
              ),
              35.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppAssets.fbLogo),
                  Image.asset(AppAssets.twitterLogo),
                  Image.asset(AppAssets.instaLogo),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppAssets.googleLogo),
                  Image.asset(AppAssets.gmailLogo),
                  Image.asset(AppAssets.whatsappLogo),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

void reviewsBottomBar(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Color(0xffF9FFFF),
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 552.h,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Reviews',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 18.h),
                  ).paddingOnly(top: 15.h, left: 160.w),
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.closeIcon))
                ],
              ),
              30.h.verticalSpace,
              Center(
                child: RatingBar.builder(
                  initialRating: 3,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 50,
                  itemBuilder: (context, _) => Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    print(rating);
                  },
                ),
              ),

              30.h.verticalSpace,
              Text(
                "Message",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                widthh: Get.width,
                maxlines: 8,
                isPassword: false,
                hint:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo efficitur neque.",
              ),
              30.h.verticalSpace,
              Center(
                  child: PrimaryButton(
                      title: "Submit", width: 268.w, isgradient: true))
              // SizedBox(height: 20),
              // IconButton(
              //   icon: Icon(Icons.close),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ],
          ),
        ),
      );
    },
  );
}
