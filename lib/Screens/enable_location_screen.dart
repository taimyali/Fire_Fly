import 'package:firefly/resources/app_assets.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EnableLocationScreen extends StatelessWidget {
  EnableLocationScreen({super.key});
  late GoogleMapController googleMapController;

  static const CameraPosition initialCameraPosition = CameraPosition(
      target: LatLng(37.42796133580664, -122.0857449655962), zoom: 14);

  Set<Marker> markers = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100.h,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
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
          "Enable Location",
          style: TextStyle(color: Colors.black, fontSize: 18.h),
        ),
        centerTitle: true,
      ),
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: initialCameraPosition,
              markers: markers,
              zoomControlsEnabled: false,
              mapType: MapType.normal,
              onMapCreated: (GoogleMapController controller) {
                googleMapController = controller;
              },
            ),
            Positioned(
                bottom: 350.h,
                left: 40.w,
                child: Image.asset(
                  AppAssets.locationwithCricle,
                  height: 348.h,
                  width: 349.w,
                )),
            Positioned(
                bottom: 40.h,
                left: 80.w,
                child: PrimaryButton(
                    title: "Enable Location", width: 268.w, isgradient: true))
          ],
        ),
      ),
    );
  }
}
