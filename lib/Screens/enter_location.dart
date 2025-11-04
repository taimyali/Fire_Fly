import 'package:firefly/resources/app_assets.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/auth_textfield.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EnterLocationScreen extends StatefulWidget {
  EnterLocationScreen({super.key});
  static const CameraPosition initialCameraPosition = CameraPosition(
      target: LatLng(37.42796133580664, -122.0857449655962), zoom: 10);

  @override
  State<EnterLocationScreen> createState() => _EnterLocationScreenState();
}

class _EnterLocationScreenState extends State<EnterLocationScreen> {
  bool fetchlocation = false;

  late GoogleMapController googleMapController;

  Set<Marker> markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // appBar: AppBar(
      //   toolbarHeight: 100.h,
      //   backgroundColor: Colors.white,
      //   surfaceTintColor: Colors.white,
      //   leading: GestureDetector(
      //     onTap: () => Get.back(),
      //     child: Padding(
      //       padding: EdgeInsets.only(left: 10.w),
      //       child: SvgPicture.asset(
      //         AppAssets.backButton,
      //         fit: BoxFit.scaleDown,
      //       ),
      //     ),
      //   ),
      //   title: Text(
      //     "Enable Location",
      //     style: TextStyle(color: Colors.black, fontSize: 18.h),
      //   ),
      //   centerTitle: true,
      // ),
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Stack(
          children: [
            Container(
              height: 200.h,
              width: 300.w,
              color: Colors.white,
            ),
            SizedBox(
              height: Get.height,
              width: Get.width,
              child: GoogleMap(
                initialCameraPosition:
                    EnterLocationScreen.initialCameraPosition,
                markers: markers,
                zoomControlsEnabled: false,
                mapType: MapType.normal,
                onMapCreated: (GoogleMapController controller) {
                  googleMapController = controller;
                },
              ),
            ),
            Container(
              height: 143.h,
              width: 430.w,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Padding(
                      padding: EdgeInsets.only(left: 10.w),
                      child: SvgPicture.asset(
                        AppAssets.backButton,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  .2.sw.horizontalSpace,
                  Text(
                    "Your Location",
                    style: TextStyle(color: Colors.black, fontSize: 18.h),
                  )
                ],
              ),
            ),
            Positioned(
                bottom: 760.h,
                left: 20.w,
                child: Row(
                  children: [
                    AuthTextField(
                      isPassword: false,
                      widthh: 310.w,
                      hint: "Enter your location..",
                    ),
                    15.w.horizontalSpace,
                    GestureDetector(
                      onTap: () {
                        fetchlocation = !fetchlocation;
                        setState(() {});
                      },
                      child: Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: Colors.white,
                        ),
                        child: SvgPicture.asset(
                          AppAssets.locIcon,
                          height: 24.h,
                          width: 24.w,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  ],
                )),
            Visibility(
              visible: fetchlocation,
              child: Positioned(
                  bottom: 260.h,
                  left: 110.w,
                  child: Container(
                    height: 38.h,
                    width: 199.w,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100.r)),
                    child: Center(child: Text("London, UK")),
                  )),
            ),
            Positioned(
                bottom: 100.h,
                left: 110.w,
                child: fetchlocation
                    ? Image.asset(
                        AppAssets.locationOn,
                        height: 204.h,
                        width: 204.w,
                      )
                    : Image.asset(
                        AppAssets.locationwithoutcircle,
                        height: 204.h,
                        width: 204.w,
                      )),
            Visibility(
                visible: fetchlocation,
                child: Positioned(
                    bottom: 40.h,
                    left: 80.w,
                    child: PrimaryButton(
                        title: "Continue", width: 268.w, isgradient: true))),
          ],
        ),
      ),
    );
  }
}
