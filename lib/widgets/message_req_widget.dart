import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessageRequestWidget extends StatelessWidget {
  final String profileImg, name, age;
  final void Function()? ontap1;
  final void Function()? ontap2;

  // final String icon1, icon2, icon3;

  const MessageRequestWidget({
    Key? key,
    required this.profileImg,
    required this.name,
    required this.age,
    this.ontap1,
    this.ontap2,
    // required this.time,
    // required this.icon1,
    // required this.icon2,
    // required this.icon3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 10.0,
      ),
      decoration: BoxDecoration(
          border: Border(
        bottom: BorderSide(width: 1.h, color: Color(0xffCFCFCF)),
      )),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(2.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 32.r,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage(profileImg),
                ),
              ),
              SizedBox(width: 10), // Add space between profile image and text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 16.h,
                        color: Color(0xff00050B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      age,
                      style: TextStyle(
                        fontSize: 12.h,
                        color: Color(0xff00050B),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              // Add space between text content and icons
            ],
          ),
          24.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                  onTap: ontap1,
                  child: PrimaryButton(
                      title: "Ignore", width: 183.w, isgradient: false)),
              GestureDetector(
                  onTap: ontap2,
                  child: PrimaryButton(
                      title: "Accept", width: 183.w, isgradient: true))
            ],
          ),
          10.h.verticalSpace
        ],
      ),
    );
  }
}
