// import 'package:firefly/Screens/star_screen.dart';
// import 'package:firefly/resources/app_assets.dart';
// import 'package:firefly/resources/export_all.dart';
// import 'package:firefly/widgets/custom_button.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class EventDetailScreen extends StatelessWidget {
//   EventDetailScreen({super.key});
//   final _controller = Get.put(EventDetailController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffF9FFFF),
//       appBar: AppBar(
//         toolbarHeight: 80.h,
//         backgroundColor: Color(0xffF9FFFF),
//         surfaceTintColor: Color(0xffF9FFFF),
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: Padding(
//             padding: EdgeInsets.only(left: 10.w),
//             child: SvgPicture.asset(
//               AppAssets.backButton,
//               fit: BoxFit.scaleDown,
//             ),
//           ),
//         ),
//         title: Text(
//           "Details",
//           style: TextStyle(color: Colors.black, fontSize: 18.h),
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Image.asset(
//               AppAssets.eventDetailImg,
//               height: 340.h,
//               width: Get.width,
//             ),
//             16.h.verticalSpace,
//             Container(
//               // height: 1800.h,
//               width: 382.w,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.2), // Shadow color
//                     spreadRadius: 3, // Spread radius
//                     blurRadius: 4, // Blur radius
//                     offset: Offset(0, 3), // Offset of the shadow
//                   ),
//                 ],
//                 borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(20.r),
//                     topRight: Radius.circular(20.r)),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Carnival Event",
//                         style: TextStyle(
//                             fontSize: 24.sp, fontWeight: FontWeight.w800),
//                       ),
//                       Text(
//                         "Social Party",
//                         style: TextStyle(
//                             fontSize: 16.sp, fontWeight: FontWeight.w400),
//                       )
//                     ],
//                   ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
//                   Divider(
//                     color: Color(0xffCFCFCF),
//                     thickness: 1.h,
//                     indent: 16.w,
//                     endIndent: 16.w,
//                   ),
//                   20.h.verticalSpace,
//                   Row(
//                     children: [
//                       Column(
//                         children: [
//                           Row(
//                             children: [
//                               SizedBox(
//                                 width: 80.w,
//                               ),
//                               Text(
//                                 "45+",
//                                 style: TextStyle(color: Color(0xff18908C)),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                       120.w.horizontalSpace,
//                       Column(
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset(AppAssets.personIcon,
//                                   height: 18.h, width: 18.w),
//                               Text(
//                                 "20 Male",
//                                 style: TextStyle(
//                                     color: Color(0xff6B6B6B), fontSize: 10),
//                               ),
//                               5.w.horizontalSpace,
//                               Image.asset(
//                                 AppAssets.personIcon,
//                                 height: 18.h,
//                                 width: 18.w,
//                               ),
//                               Text(
//                                 "30 Female",
//                                 style: TextStyle(
//                                     color: Color(0xff6B6B6B), fontSize: 10),
//                               ),
//                             ],
//                           ),
//                           3.h.verticalSpace,
//                           Row(
//                             children: [
//                               Text(
//                                 "Max 40 Participants",
//                                 style: TextStyle(
//                                     color: Color(0xff6B6B6B), fontSize: 12),
//                               )
//                             ],
//                           )
//                         ],
//                       )
//                     ],
//                   ),
//                   20.h.verticalSpace,
//                   Divider(
//                     color: Color(0xffCFCFCF),
//                     thickness: 1.h,
//                     indent: 16.w,
//                     endIndent: 16.w,
//                   ),
//                   24.h.verticalSpace,
//                   GetBuilder<EventDetailController>(
//                       init: _controller,
//                       builder: (context) {
//                         return Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             GestureDetector(
//                                 onTap: () {
//                                   _controller.setCattIndex(1);
//                                 },
//                                 child: Container(
//                                   width: 81.w,
//                                   height: 62.h,
//                                   decoration: BoxDecoration(
//                                     color: _controller.tabIndex == 1
//                                         ? Color(0xff18908C)
//                                         : Color(0xffD2D2D2),
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     border: Border.all(
//                                         width: 1.w, color: Color(0xffB9B9B9)),
//                                   ),
//                                   child: Center(
//                                       child: Text(
//                                     " Tues\n16th",
//                                     style: TextStyle(
//                                         color: _controller.tabIndex == 1
//                                             ? Colors.white
//                                             : Color(0xff888888),
//                                         fontSize: 16.h,
//                                         fontWeight: FontWeight.w600),
//                                   )),
//                                 ).paddingSymmetric(horizontal: 5.w)),
//                             GestureDetector(
//                                 onTap: () {
//                                   _controller.setCattIndex(2);
//                                 },
//                                 child: Container(
//                                   width: 81.w,
//                                   height: 62.h,
//                                   decoration: BoxDecoration(
//                                     color: _controller.tabIndex == 2
//                                         ? Color(0xff18908C)
//                                         : Color(0xffD2D2D2),
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     border: Border.all(
//                                         width: 1.w, color: Color(0xffB9B9B9)),
//                                   ),
//                                   child: Center(
//                                       child: Text(
//                                     " Tues\n16th",
//                                     style: TextStyle(
//                                         color: _controller.tabIndex == 2
//                                             ? Colors.white
//                                             : Color(0xff888888),
//                                         fontSize: 16.h,
//                                         fontWeight: FontWeight.w600),
//                                   )),
//                                 ).paddingSymmetric(horizontal: 5.w)),
//                             GestureDetector(
//                                 onTap: () {
//                                   _controller.setCattIndex(3);
//                                 },
//                                 child: Container(
//                                   width: 81.w,
//                                   height: 62.h,
//                                   decoration: BoxDecoration(
//                                     color: _controller.tabIndex == 3
//                                         ? Color(0xff18908C)
//                                         : Color(0xffD2D2D2),
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     border: Border.all(
//                                         width: 1.w, color: Color(0xffB9B9B9)),
//                                   ),
//                                   child: Center(
//                                       child: Text(
//                                     " Tues\n16th",
//                                     style: TextStyle(
//                                         color: _controller.tabIndex == 3
//                                             ? Colors.white
//                                             : Color(0xff888888),
//                                         fontSize: 16.h,
//                                         fontWeight: FontWeight.w600),
//                                   )),
//                                 ).paddingSymmetric(horizontal: 5.w)),
//                             GestureDetector(
//                                 onTap: () {
//                                   _controller.setCattIndex(4);
//                                 },
//                                 child: Container(
//                                   width: 81.w,
//                                   height: 62.h,
//                                   decoration: BoxDecoration(
//                                     color: _controller.tabIndex == 4
//                                         ? Color(0xff18908C)
//                                         : Color(0xffD2D2D2),
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     border: Border.all(
//                                         width: 1.w, color: Color(0xffB9B9B9)),
//                                   ),
//                                   child: Center(
//                                       child: Text(
//                                     " Tues\n16th",
//                                     style: TextStyle(
//                                         color: _controller.tabIndex == 4
//                                             ? Colors.white
//                                             : Color(0xff888888),
//                                         fontSize: 16.h,
//                                         fontWeight: FontWeight.w600),
//                                   )),
//                                 ).paddingSymmetric(horizontal: 5.w)),
//                           ],
//                         );
//                       }),
//                   32.h.verticalSpace,
//                   Text(
//                     "About:",
//                     style:
//                         TextStyle(fontSize: 16.h, fontWeight: FontWeight.w600),
//                   ).paddingOnly(
//                     right: 290.w,
//                   ),
//                   8.h.verticalSpace,
//                   Text(
//                     "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo efficitur neque.",
//                     style:
//                         TextStyle(fontSize: 13.h, fontWeight: FontWeight.w400),
//                   ).paddingOnly(right: 16.w, left: 16.w),
//                   24.h.verticalSpace,
//                   Divider(
//                     color: Color(0xffCFCFCF),
//                     thickness: 1.h,
//                     indent: 16.w,
//                     endIndent: 16.w,
//                   ),
//                   24.h.verticalSpace,
//                   EventDetailTile(),
//                   EventDetailTile(),
//                   EventDetailTile(),
//                   EventDetailTile(),
//                   Text(
//                     "Event Itinerary:",
//                     style:
//                         TextStyle(fontSize: 16.h, fontWeight: FontWeight.w600),
//                   ).paddingOnly(
//                     right: 230.w,
//                   ),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   EventTimings().paddingSymmetric(horizontal: 18.w),
//                   90.h.verticalSpace,
//                   PrimaryButton(
//                           title: "Join Now", width: 268.w, isgradient: true)
//                       .paddingOnly(bottom: 30.h)
//                 ],
//               ),
//             ).paddingOnly(bottom: 20.h)
//             // 60.h.verticalSpace,
//           ],
//         ),
//       ),
//     );
//   }
// }

// class EventTimings extends StatelessWidget {
//   const EventTimings({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Column(
//           children: [
//             Container(
//               height: 75.h,
//               width: 28.w,
//               decoration: BoxDecoration(
//                 color: Color(0xffF1FFFF),
//               ),
//               child: Center(
//                 child: Container(
//                   height: 8.h,
//                   width: 8.w,
//                   decoration: BoxDecoration(
//                       shape: BoxShape.circle, color: Colors.black),
//                 ),
//               ),
//             )
//           ],
//         ),
//         10.w.horizontalSpace,
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Text(
//                   "Event Start",
//                   style: TextStyle(fontSize: 14.h, fontWeight: FontWeight.w600),
//                 )
//               ],
//             ),
//             Row(
//               children: [
//                 Text(
//                   "04:00 pm:",
//                   style: TextStyle(
//                       fontSize: 12.h,
//                       fontWeight: FontWeight.w400,
//                       color: Color(0xff00050B)),
//                 )
//               ],
//             )
//           ],
//         )
//       ],
//     );
//   }
// }

// class EventDetailTile extends StatelessWidget {
//   const EventDetailTile({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Image.asset(AppAssets.calendar),
//             12.w.horizontalSpace,
//             Text(
//               "Start Date:",
//               style: TextStyle(
//                   color: Color(0xff6B6B6B),
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500),
//             ),
//             140.w.horizontalSpace,
//             Text("16 August, 2023",
//                 style: TextStyle(
//                     color: Color(0xff6B6B6B),
//                     fontSize: 12,
//                     fontWeight: FontWeight.w400))
//           ],
//         ).paddingSymmetric(horizontal: 16.w),
//         16.h.verticalSpace,
//         Divider(
//           color: Color(0xffCFCFCF),
//           thickness: 1.h,
//           indent: 16.w,
//           endIndent: 16.w,
//         ),
//         16.h.verticalSpace,
//       ],
//     );
//   }
// }

// // class EventTabWidget extends StatelessWidget {
// //   final String text;
// //   const EventTabWidget({
// //     super.key,
// //     required this.text,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final controller = Get.put(EventDetailController());

// //     ;
// //   }
// // }