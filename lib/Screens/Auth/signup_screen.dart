import 'dart:developer';

import 'package:firefly/resources/export_all.dart';
import 'package:flutter/foundation.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpScreen> {
  FocusNode emailFocusNode = FocusNode();

  FocusNode passFocusNode = FocusNode();
  FocusNode cpassFocusNode = FocusNode();

  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
  final cpasscontroller = TextEditingController();

  bool myBool = false;

  Color fillColorone = Colors.transparent;

  Color iconColorone = Colors.grey;
  Color fillColortwo = Colors.transparent;

  Color iconColortwo = Colors.grey;
  Color fillColorthree = Colors.transparent;

  Color iconColorthree = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return BackgroundImageContainer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    60.h.verticalSpace,
                    Center(
                      child: Image(
                        width: 180.18.w,
                        height: 152.69.h,
                        image: const AssetImage(
                          AppAssets.logo,
                        ),
                      ),
                    ),
                    40.h.verticalSpace,
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Don’t have an account? Create your \nnew account.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    40.h.verticalSpace,
                    Column(
                      children: [
                        Focus(
                          onFocusChange: (hasFocus) {
                            if (hasFocus) {
                              setState(() {
                                fillColorone = Colors.white;
                                iconColorone = Colors.black;
                              });
                              log(hasFocus.toString());
                            } else {
                              setState(() {
                                fillColorone = Colors.transparent;
                                iconColorone = Colors.white;
                              });
                              log(hasFocus.toString());
                            }
                          },
                          child: AuthTextField(
                            controller: emailcontroller,
                            focus: emailFocusNode,
                            prefixIcon: SvgPicture.asset(
                              height: 20.h,
                              fit: BoxFit.scaleDown,
                              AppAssets.emailicon,
                              colorFilter: ColorFilter.mode(
                                iconColorone,
                                BlendMode.srcIn,
                              ),
                            ),
                            widthh: Get.width,
                            isPassword: false,
                            hint: "abc123@gmail.com",
                            fillColor: fillColorone,
                          ),
                        ),
                        24.h.verticalSpace,
                        Focus(
                          onFocusChange: (hasFocus) {
                            if (hasFocus) {
                              setState(() {
                                fillColortwo = Colors.white;
                                iconColortwo = Colors.black;
                              });
                              log(hasFocus.toString());
                            } else {
                              setState(() {
                                fillColortwo = Colors.transparent;
                                iconColortwo = Colors.white;
                              });
                              log(hasFocus.toString());
                            }
                          },
                          child: AuthTextField(
                            controller: passcontroller,
                            focus: passFocusNode,
                            prefixIcon: SvgPicture.asset(
                              height: 20.h,
                              fit: BoxFit.scaleDown,
                              AppAssets.lockicon,
                              colorFilter: ColorFilter.mode(
                                iconColortwo,
                                BlendMode.srcIn,
                              ),
                            ),
                            widthh: Get.width,
                            isPassword: false,
                            hint: "Enter Password",
                            fillColor: fillColortwo,
                          ),
                        ),
                        24.h.verticalSpace,
                        Focus(
                          onFocusChange: (hasFocus) {
                            if (hasFocus) {
                              setState(() {
                                fillColorthree = Colors.white;
                                iconColorthree = Colors.black;
                              });
                              log(hasFocus.toString());
                            } else {
                              setState(() {
                                fillColorthree = Colors.transparent;
                                iconColorthree = Colors.white;
                              });
                              log(hasFocus.toString());
                            }
                          },
                          child: AuthTextField(
                            controller: cpasscontroller,
                            focus: cpassFocusNode,
                            prefixIcon: SvgPicture.asset(
                              height: 20.h,
                              fit: BoxFit.scaleDown,
                              AppAssets.lockicon,
                              colorFilter: ColorFilter.mode(
                                iconColorthree,
                                BlendMode.srcIn,
                              ),
                            ),
                            widthh: Get.width,
                            isPassword: false,
                            hint: "Enter Password",
                            fillColor: fillColorthree,
                          ),
                        ),
                      ],
                    ),
                    16.h.verticalSpace,
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          myBool = !myBool;
                          if (kDebugMode) {
                            print(myBool.toString());
                          }
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            height: 18.sp,
                            width: 18.sp,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check,
                                size: 15.h,
                                color:
                                    myBool ? Colors.white : Colors.transparent,
                              ),
                            ),
                          ),
                          8.w.horizontalSpace,
                          Text(
                            'I agree to the Terms of Service & Privacy Policy',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        ],
                      ),
                    ),
                    32.h.verticalSpace,
                    CustomButtonOne(
                      onTap: () {
                        Get.to(() => OtpScreen(
                              from: AppConst.fromSignUp,
                            ));
                      },
                      text: "Sign Up",
                    ),
                    230.h.verticalSpace,
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 48.h),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => const LoginScreen());
                    },
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Already have an account? ',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: 'Log In',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
