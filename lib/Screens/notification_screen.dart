import 'package:firefly/Screens/message_request_screen.dart';
import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FFFF),
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: AppColors.backgroundColor,
        leading: GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: Image(image: AssetImage(AppAssets.drawerimage))),
        actions: [
          //! NEED TO CHANGE THIS AFTER
          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.calendarHome)),
          //! NEED TO CHANGE THIS AFTER

          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.settingHome))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today",
                style: TextStyle(
                  fontSize: 18.h,
                  color: Color(0xff00050B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              16.h.verticalSpace,
              Divider(
                thickness: 1.h,
                indent: 10.w,
                endIndent: 10.w,
                color: Color(0xffCFCFCF),
              ),
              // 24.h.verticalSpace,

              ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  itemBuilder: ((context, index) {
                    return GestureDetector(
                      onTap: () => Get.to(() => MessageRequestScreen()),
                      child: CustomNotificationWidget(
                        age: "23 Years Old",
                        icon1: AppAssets.filledStarIcon,
                        icon2: AppAssets.filledHeartIcon,
                        icon3: AppAssets.filledHandshakeIcon,
                        name: "Benjamin Powell",
                        profileImg: AppAssets.profileImage,
                        time: "56min ago",
                      ),
                    );
                  })),
              10.h.verticalSpace,
              Text(
                "Yesterday",
                style: TextStyle(
                  fontSize: 18.h,
                  color: Color(0xff00050B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              16.h.verticalSpace,
              Divider(
                thickness: 1.h,
                indent: 10.w,
                endIndent: 10.w,
                color: Color(0xffCFCFCF),
              ),
              // 24.h.verticalSpace,
              ListView.builder(
                  itemCount: 6,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: ((context, index) {
                    return CustomNotificationWidget(
                      age: "23 Years Old",
                      icon1: AppAssets.filledStarIcon,
                      icon2: AppAssets.filledHeartIcon,
                      icon3: AppAssets.filledHandshakeIcon,
                      name: "Benjamin Powell",
                      profileImg: AppAssets.profileImage,
                      time: "56min ago",
                    );
                  })),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomNotificationWidget extends StatelessWidget {
  final String profileImg, name, age, time;
  final String icon1, icon2, icon3;

  const CustomNotificationWidget({
    Key? key,
    required this.profileImg,
    required this.name,
    required this.age,
    required this.time,
    required this.icon1,
    required this.icon2,
    required this.icon3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 10.0,
      ),
      // decoration: BoxDecoration(
      //   // border: Border(
      //   //   bottom: BorderSide(width: 1.h, color: Color(0xffCFCFCF)),
      //   ),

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
          SizedBox(width: 10), // Add space between text content and icons
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: TextStyle(
                  fontSize: 10.h,
                  color: Color(0xff00050B),
                  fontWeight: FontWeight.w400,
                ),
              ),
              8.h.verticalSpace,
              Row(
                children: [
                  Image.asset(icon1),
                  8.w.horizontalSpace,
                  // .paddingOnly(left: 7.w),
                  Image.asset(icon2),
                  8.w.horizontalSpace,

                  // .paddingOnly(left: 7.w),
                  Image.asset(
                    icon3,
                    height: 32.h,
                  ),
                  4.w.horizontalSpace,

                  // .paddingOnly(left: 7.w),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
