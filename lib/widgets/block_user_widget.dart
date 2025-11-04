import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlockedUserWidget extends StatelessWidget {
  final String profileImg, name, age;

  const BlockedUserWidget({
    Key? key,
    required this.profileImg,
    required this.name,
    required this.age,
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
        ),
      ),
      child: Row(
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
                SizedBox(height: 4), // Add space between name and age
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
          // Spacer(), // Add a spacer to take up the available space
          Container(
            width: 74.w,
            height: 31.h,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(30.0),
            ),
            child: Center(
              child: Text(
                'Unblock',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          // Add space between text content and container
        ],
      ),
    );
  }
}
