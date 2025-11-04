import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/chats_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/event_container_2.dart';
import 'package:firefly/widgets/groups_widget.dart';
import 'package:firefly/widgets/payment_tile.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyEventsScreen extends StatefulWidget {
  MyEventsScreen({super.key});

  @override
  State<MyEventsScreen> createState() => _MyEventsScreenState();
}

class _MyEventsScreenState extends State<MyEventsScreen> {
  bool myBool = false;
  final navigatorController = Get.put(NavigatorController());
  late GoogleMapController googleMapController;

  static const CameraPosition initialCameraPosition = CameraPosition(
      target: LatLng(37.42796133580664, -122.0857449655962), zoom: 14);

  Set<Marker> markers = {};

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
        title: GetBuilder(
            init: navigatorController,
            builder: (controller) {
              return Text(
                controller.isChats ? "My Events" : "My Past Events",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.h,
                    fontWeight: FontWeight.w600),
              );
            }),
        centerTitle: true,
      ),
      body: GetBuilder(
          init: navigatorController,
          builder: (controller) {
            return ListView(
              children: [
                //Search

                //Chats / Groups

                Container(
                    padding: EdgeInsets.all(4.r),
                    height: 56.h,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(
                        color: Colors.grey,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            controller.setchats(true);
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                gradient: controller.isChats
                                    ? AppColors.secondryGradient
                                    : null,
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              width: 168.w,
                              child: Center(
                                  child: Text(
                                "Upcoming",
                                style: TextStyle(
                                    color: controller.isChats
                                        ? Colors.white
                                        : const Color(0xff848484),
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600),
                              ))),
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.setchats(false);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: controller.isChats
                                  ? null
                                  : AppColors.secondryGradient,
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                            width: 168.w,
                            child: Center(
                              child: Text(
                                "Past",
                                style: TextStyle(
                                    color: controller.isChats
                                        ? const Color(0xff848484)
                                        : Colors.white,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )).paddingSymmetric(horizontal: 20.w),
                16.h.verticalSpace,
                controller.isChats
                    ? Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 0.65.sh,
                              // width: Get.width,
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: 4,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisExtent: 275.h,
                                        crossAxisSpacing: 16.w,
                                        mainAxisSpacing: 24.h),
                                itemBuilder: (context, index) {
                                  return EventContainer2(
                                    discription: eventlist[index].description,
                                    eventname: eventlist[index].eventname,
                                    image: eventlist[index].image,
                                  );
                                },
                              ),
                            ),
                            Container(
                              height: 250.h,
                              decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: Colors.grey.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    )
                                  ],
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(30.r),
                                    bottomRight: Radius.circular(30.r),
                                  )),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24.r),
                                child: GoogleMap(
                                  initialCameraPosition: initialCameraPosition,
                                  markers: markers,
                                  zoomControlsEnabled: false,
                                  mapType: MapType.normal,
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                    googleMapController = controller;
                                  },
                                ),
                              ),
                            ),
                            30.h.verticalSpace,
                          ],
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 0.65.sh,
                              // width: Get.width,
                              child: GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: 4,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisExtent: 275.h,
                                        crossAxisSpacing: 16.w,
                                        mainAxisSpacing: 24.h),
                                itemBuilder: (context, index) {
                                  return EventContainer2(
                                    discription: eventlist[index].description,
                                    eventname: eventlist[index].eventname,
                                    image: eventlist[index].image,
                                  );
                                },
                              ),
                            ),
                            Container(
                              height: 250.h,
                              decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(4.r, 16.r),
                                      color: Colors.grey.withOpacity(0.2.r),
                                      blurRadius: 24.r,
                                    )
                                  ],
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(30.r),
                                    bottomRight: Radius.circular(30.r),
                                  )),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24.r),
                                child: GoogleMap(
                                  initialCameraPosition: initialCameraPosition,
                                  markers: markers,
                                  zoomControlsEnabled: false,
                                  mapType: MapType.normal,
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                    googleMapController = controller;
                                  },
                                ),
                              ),
                            ),
                            30.h.verticalSpace,
                          ],
                        ),
                      ),
              ],
            );
          }),
    );
  }
}
