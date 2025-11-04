import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/event_container_2.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AttendedEventsScreen extends StatelessWidget {
  AttendedEventsScreen({super.key});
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
        title: Text(
          "Attended Events",
          style: TextStyle(color: Colors.black, fontSize: 18.h),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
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
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
                    onMapCreated: (GoogleMapController controller) {
                      googleMapController = controller;
                    },
                  ),
                ),
              ),
              30.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
