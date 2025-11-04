import 'package:firefly/resources/export_all.dart';

class EventContainer extends StatelessWidget {
  final String eventname, discription, image;
  const EventContainer(
      {super.key,
      required this.eventname,
      required this.discription,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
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
                    Container(
                      width: 30.w,
                      height: 30.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: const Alignment(-0.13, -0.99),
                          end: const Alignment(0.13, 0.99),
                          colors: [
                            const Color(0xFF092866).withOpacity(0.10),
                            const Color(0xFF188F8C).withOpacity(0.10),
                            const Color(0xFF22BE3E).withOpacity(0.10)
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0x19000000),
                            blurRadius: 12.r,
                            offset: const Offset(2, 2),
                          )
                        ],
                      ),
                      child: const Center(
                          child: Icon(Icons.keyboard_arrow_right_rounded)),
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
