import 'package:firefly/resources/export_all.dart';
import 'package:flutter/material.dart';

class EventContainer2 extends StatelessWidget {
  final String eventname, discription, image;
  const EventContainer2(
      {super.key,
      required this.eventname,
      required this.discription,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 114.h,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0x1E000000),
            blurRadius: 16.sp,
            offset: const Offset(0, 8),
          )
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Container(
              height: 114.h,
              decoration: ShapeDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    image,
                  ),
                  fit: BoxFit.cover,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                ),
                shadows: [
                  BoxShadow(
                    color: const Color(0x1E000000),
                    blurRadius: 16.r,
                    offset: const Offset(0, 8),
                  )
                ],
              )),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 17.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Art Event',
                      style: TextStyle(
                        color: AppColors.textColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'March 14, 2023',
                      style: TextStyle(
                        color: AppColors.headinggreyColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
                8.h.verticalSpace,
                Text(
                  textAlign: TextAlign.left,
                  'Lorem ipsum dolor sit amet.\ndolor sit amet.',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                10.h.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AppAssets.redlocIcon),
                        8.w.horizontalSpace,
                        Text(
                          'London, Uk',
                          style: TextStyle(
                            color: AppColors.textColor,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Color(0xffFF9601),
                          size: 16.sp,
                        ),
                        3.w.horizontalSpace,
                        Text(
                          "4.9",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
