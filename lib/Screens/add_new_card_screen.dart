import 'package:firefly/Controllers/event_detail_controller.dart';
import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_radio_tile.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/message_req_widget.dart';
import 'package:flutter/cupertino.dart';

class AddNewCardScreen extends StatefulWidget {
  AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() => _AddNewCardScreenState();
}

class _AddNewCardScreenState extends State<AddNewCardScreen> {
  final _controller = Get.put(EventDetailController());
  bool myBool = false;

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
            "Add New Card",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GetBuilder<EventDetailController>(
                  init: _controller,
                  builder: (context) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                            onTap: () {
                              _controller.setCattIndex(1);
                            },
                            child: Container(
                              width: 120.w,
                              height: 120.h,
                              decoration: BoxDecoration(
                                color: _controller.tabIndex == 1
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(
                                    width: 1.w,
                                    color: _controller.tabIndex == 1
                                        ? Color(0xff18908C)
                                        : Color(0xffB9B9B9)),
                              ),
                              child: Center(
                                  child: Image.asset(AppAssets.applePay)),
                            ).paddingSymmetric(horizontal: 5.w)),
                        GestureDetector(
                            onTap: () {
                              _controller.setCattIndex(2);
                            },
                            child: Container(
                              width: 120.w,
                              height: 120.h,
                              decoration: BoxDecoration(
                                color: _controller.tabIndex == 2
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(
                                    width: 1.w,
                                    color: _controller.tabIndex == 2
                                        ? Color(0xff18908C)
                                        : Color(0xffB9B9B9)),
                              ),
                              child:
                                  Center(child: Image.asset(AppAssets.visaPay)),
                            ).paddingSymmetric(horizontal: 5.w)),
                        GestureDetector(
                            onTap: () {
                              _controller.setCattIndex(3);
                            },
                            child: Container(
                              width: 120.w,
                              height: 120.h,
                              decoration: BoxDecoration(
                                color: _controller.tabIndex == 3
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(
                                    width: 1.w,
                                    color: _controller.tabIndex == 3
                                        ? Color(0xff18908C)
                                        : Color(0xffB9B9B9)),
                              ),
                              child:
                                  Center(child: Image.asset(AppAssets.payPal)),
                            ).paddingSymmetric(horizontal: 5.w)),
                      ],
                    );
                  },
                ),
                30.h.verticalSpace,
                Image.asset(
                  AppAssets.creditCard,
                  height: 280.h,
                  width: 400.w,
                ),
                32.h.verticalSpace,
                Text(
                  "Card Holder",
                  style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                ).paddingOnly(left: 15.w),
                8.h.verticalSpace,
                CustomTextfield(
                  fborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100.r),
                      borderSide: BorderSide(width: 1.w, color: Colors.teal)),
                  widthh: 382.w,
                  isPassword: false,
                  hint: "",
                ),
                32.h.verticalSpace,
                Text(
                  "Card Number",
                  style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                ).paddingOnly(left: 15.w),
                8.h.verticalSpace,
                CustomTextfield(
                  fborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100.r),
                      borderSide: BorderSide(width: 1.w, color: Colors.teal)),
                  widthh: 382.w,
                  isPassword: false,
                  hint: "",
                ),
                24.h.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Exp Date",
                          style: TextStyle(
                              fontSize: 16.h, color: Color(0xff848484)),
                        ).paddingOnly(left: 15.w),
                        8.h.verticalSpace,
                        CustomTextfield(
                          fborder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100.r),
                              borderSide:
                                  BorderSide(width: 1.w, color: Colors.teal)),
                          widthh: 183.w,
                          isPassword: false,
                          keyboard: TextInputType.datetime,
                          hint: "",
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "CVV",
                          style: TextStyle(
                              fontSize: 16.h, color: Color(0xff848484)),
                        ).paddingOnly(left: 15.w),
                        8.h.verticalSpace,
                        CustomTextfield(
                          fborder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100.r),
                              borderSide:
                                  BorderSide(width: 1.w, color: Colors.teal)),
                          widthh: 183.w,
                          isPassword: false,
                          keyboard: TextInputType.number,
                          hint: "",
                        ),
                      ],
                    )
                    //  32.h.verticalSpace,
                  ],
                ),
                26.h.verticalSpace,
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Save card details",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: -5.r,
                              blurRadius: 25.r,
                              offset: Offset(2.r, 2.r),
                              color: Colors.grey.withOpacity(0.2.r),
                            )
                          ],
                        ),
                        child: Transform.scale(
                          scale: 0.8.r,
                          child: CupertinoSwitch(
                            thumbColor: myBool ? Colors.teal : Colors.grey,
                            trackColor: Colors.white,
                            activeColor: Colors.white,
                            value: myBool,
                            onChanged: (value) {
                              setState(
                                () {
                                  myBool = value;
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ]),
                36.h.verticalSpace,
                Center(
                    child: GestureDetector(
                  onTap: () => Get.close(1),
                  child: PrimaryButton(
                      title: "Add Now", width: 268.w, isgradient: true),
                )),
                44.h.verticalSpace
              ],
            ),
          ),
        ));
  }
}
