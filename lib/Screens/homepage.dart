import 'package:firefly/Screens/upcoming_events_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/bottom_sheets_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedValue = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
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
          const Image(image: AssetImage("assets/images/location.png")),
          SizedBox(
              width: 150.w,
              child: CustomDropDownButton(item: const [
                "London,Uk",
                "Manchester United",
                "Birmingham",
                "New York",
              ], hintText: "Location")),
          //! NEED TO CHANGE THIS AFTER
          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.calendarHome)),
          //! NEED TO CHANGE THIS AFTER

          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.settingHome))
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        children: [
          10.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x14000000),
                      blurRadius: 24.sp,
                      offset: const Offset(4, 8),
                    )
                  ],
                ),
                child: AuthTextField(
                    hint: 'Search for....',
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(left: 24.w, right: 16.w),
                      child: SvgPicture.asset(
                        AppAssets.searchicon,
                        height: 22.h,
                        width: 22.w,
                      ),
                    ),
                    heightt: 56.h,
                    widthh: 310.w,
                    isPassword: false),
              ),
              GestureDetector(
                onTap: () {
                  filterBottomBar(context);
                },
                child: Image(
                  width: 70.w,
                  height: 70.h,
                  image: const AssetImage(AppAssets.filterIcon),
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          32.h.verticalSpace,
          HeadingWithViewAll(
            title: "Event Categories",
            onTap: () {},
          ),
          24.h.verticalSpace,
          SizedBox(
            height: 55.h,
            width: 60,
            child: ListView.builder(
              padding: EdgeInsets.only(right: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: 6,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 15.w),
                  child: const GradientCategoryContainer(
                    name: 'Adventure for two',
                  ),
                );
              },
            ),
          ),
          32.h.verticalSpace,
          HeadingWithViewAll(
            title: "Upcoming Events",
            onTap: () {
              Get.to(() => UpcomingEventsScreen());
            },
          ),
          24.h.verticalSpace,
          SizedBox(
            height: 0.65.sh,
            // width: Get.width,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 285.h,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 24.h),
              itemBuilder: (context, index) {
                return EventContainer(
                  discription: eventlist[index].description,
                  eventname: eventlist[index].eventname,
                  image: eventlist[index].image,
                );
              },
            ),
          ),
          120.h.verticalSpace,
        ],
      ),
    );
  }
}
