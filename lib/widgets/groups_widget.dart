import 'package:firefly/resources/export_all.dart';
import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';

class GroupsWidget extends StatelessWidget {
  GroupsWidget({super.key});

  final settings = RestrictedPositions(
    maxCoverage: 0.5.r,
    minCoverage: 0.7.r,
    align: StackAlign.right,
    laying: StackLaying.last,
  );
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: Get.width,
          child: Row(
            children: [
              //ImageAndReact
              Column(
                children: [
                  //!Image
                  SizedBox(
                    width: 70,
                    child: AvatarStack(
                        height: 45.h,
                        width: 70.w,
                        borderColor: Colors.white,
                        borderWidth: 1.5.w,
                        settings: settings,
                        avatars: [
                          for (var n = 0; n < 3; n++)
                            const AssetImage(AppAssets.profileImage)
                        ]),
                  ),

                  // Container(
                  //   height: 56.h,
                  //   width: 56.w,
                  //   padding: EdgeInsets.all(5.r),
                  //   decoration: const BoxDecoration(
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: Color(
                  //               0x99000000), // Shadow color with opacity (8% opacity of black color)
                  //           offset:
                  //               Offset(5, 4), // Shadow position (X: 5, Y: 4)
                  //           blurRadius: 18, // Blur radius
                  //           spreadRadius: 0, // Spread radius
                  //         ),
                  //       ],
                  //       shape: BoxShape.circle,
                  //       color: Colors.white,
                  //       image: DecorationImage(
                  //           image: AssetImage(AppAssets.profileImage))),
                  // ),
                  8.h.verticalSpace,

                  //react
                  // Row(
                  //   children: [
                  //     Image.asset(
                  //         width: 18.w,
                  //         height: 18.h,
                  //         AppAssets.filledHandshakeIcon),
                  //     6.w.horizontalSpace,
                  //     Image.asset(
                  //         width: 18.w, height: 18.h, AppAssets.filledHeartIcon)
                  //   ],
                  // )
                ],
              ),
              16.w.horizontalSpace,
              //Name and Age
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Event Party Group',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 17.sp,
                    ),
                  ),
                  8.h.verticalSpace,
                  Text('300 Members',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        color: const Color(0xff00050B),
                      ))
                ],
              )
            ],
          ),
        ),
        16.h.verticalSpace,
        const Divider(
          color: Color(0xffCFCFCF),
        )
      ],
    );
  }
}
