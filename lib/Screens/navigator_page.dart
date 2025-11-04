import 'package:firefly/Screens/all_chats_screen.dart';
import 'package:firefly/Screens/create_event_screen.dart';
import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/Screens/notification_screen.dart';
import 'package:firefly/Screens/profile_screen.dart';
import 'package:firefly/resources/export_all.dart';

class NavigatorPage extends StatefulWidget {
  const NavigatorPage({super.key});

  @override
  State<NavigatorPage> createState() => _NavigatorPageState();
}

class _NavigatorPageState extends State<NavigatorPage> {
  final bottomController = Get.put(NavigatorController());
  final List<Widget> screens = [
    const HomePage(),
    CreateEventScreen(),
    NotificationScreen(),

    // const DonationPage(),
    const AllChatsScreen(),
    const MyProfileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      // backgroundColor: Colors.white.withOpacity(.1),
      body: GetBuilder(
        init: bottomController,
        builder: (controller) {
          return Stack(
            children: [
              screens[controller.currentbottom],
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: CustomBottomNavigationBar(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CustomBottomNavigationBar extends StatelessWidget {
  CustomBottomNavigationBar({
    super.key,
  });
  final bottomController = Get.put(NavigatorController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavigatorController>(
      init: bottomController,
      builder: (controller) {
        return Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: Container(
              height: 86.h,
              width: Get.width,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40.r),
                    topRight: Radius.circular(40.r),
                  ),
                ),
                shadows: [
                  BoxShadow(
                    color: const Color(0x1E000000),
                    blurRadius: 24.r,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  bottomController.currentbottom == 0
                      ? BottomContainerWidget(
                          icon: AppAssets.filledHomeIcon,
                          text: "Home",
                        )
                      : GestureDetector(
                          onTap: () {
                            bottomController.setCurrentBottom(0);
                          },
                          child: ImageIcon(
                              AssetImage(
                                AppAssets.homeIcon,
                              ),
                              size: 20.h,
                              color: Color(0xff999B9D)),
                        ),
                  bottomController.currentbottom == 1
                      ? BottomContainerWidget(
                          icon: AppAssets.filledMoreIcon,
                          text: "Event Creation",
                        )
                      : GestureDetector(
                          onTap: () {
                            bottomController.setCurrentBottom(1);
                          },
                          child: ImageIcon(
                            AssetImage(AppAssets.moreIcon),
                            size: 20.h,
                          ),
                        ),
                  bottomController.currentbottom == 2
                      ? BottomContainerWidget(
                          icon: AppAssets.filledFireflyIcon,
                          text: "Notification",
                        )
                      : GestureDetector(
                          onTap: () {
                            bottomController.setCurrentBottom(2);
                          },
                          child: ImageIcon(
                            AssetImage(
                              AppAssets.smallFirefly,
                            ),
                            color: Color(0xff999B9D),
                            size: 20.h,
                          ),
                        ),
                  bottomController.currentbottom == 3
                      ? BottomContainerWidget(
                          icon: AppAssets.filledMessageIcon,
                          text: "Chats",
                        )
                      : GestureDetector(
                          onTap: () {
                            bottomController.setCurrentBottom(3);
                          },
                          child: ImageIcon(
                            AssetImage(AppAssets.messageIcon),
                            color: Color(0xff999B9D),
                            size: 20.h,
                          ),
                        ),
                  bottomController.currentbottom == 4
                      ? BottomContainerWidget(
                          icon: AppAssets.filledPersonIcon,
                          text: "Profile",
                        )
                      : GestureDetector(
                          onTap: () {
                            bottomController.setCurrentBottom(4);
                          },
                          child: ImageIcon(
                            AssetImage(AppAssets.personIcon),
                            size: 20.h,
                          ),
                        )
                ],
              ).paddingSymmetric(horizontal: 24.w)),
        );
      },
    );
  }
}

class BottomContainerWidget extends StatelessWidget {
  final String icon, text;
  const BottomContainerWidget({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        // width: 83.w,
        // height: 38.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.r),
          gradient: AppColors.primaryGradient,
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              height: 20.h,
              width: 20.w,
            ),
            5.w.horizontalSpace,
            GradientText(text: text, gradient: AppColors.secondryGradient),
          ],
        ).paddingSymmetric(horizontal: 11.w, vertical: 8.h));
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final double fontSize;

  GradientText({
    required this.text,
    required this.gradient,
    this.fontSize = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return gradient.createShader(bounds);
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500, // Example of styling
          color: Colors.white, // Color is ignored when using ShaderMask
        ),
      ),
    );
  }
}
