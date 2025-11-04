import 'dart:developer';
import 'package:firefly/Screens/Auth/forgot_password.dart';
import 'package:firefly/Screens/Auth/signup_screen.dart';
import 'package:firefly/Screens/navigator_page.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:flutter/foundation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  FocusNode emailFocusNode = FocusNode();

  FocusNode passFocusNode = FocusNode();

  final emailcontroller = TextEditingController();

  final passcontroller = TextEditingController();

  bool myBool = false;

  Color fillColorone = Colors.transparent;

  Color iconColorone = Colors.grey;
  Color fillColortwo = Colors.transparent;

  Color iconColortwo = Colors.grey;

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
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Welcome Back! Login to your account.',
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
                      ],
                    ),
                    16.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                                    color: myBool
                                        ? Colors.white
                                        : Colors.transparent,
                                  ),
                                ),
                              ),
                              8.w.horizontalSpace,
                              Text(
                                'Remember Me',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => const ForgotPasswordScreen());
                          },
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    32.h.verticalSpace,
                    CustomButtonOne(
                      onTap: () {
                        Get.to(() => const NavigatorPage());
                      },
                      text: "Login",
                    ),
                    48.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          // height: 50,
                          height: 1.h,
                          width: 102.w,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [Colors.white, Colors.transparent],
                            ),
                          ),
                        ),
                        Text(
                          'Or Continue with',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Container(
                          height: 1.h,
                          width: 102.w,
                          decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [Colors.transparent, Colors.white])),
                        )
                      ],
                    ),
                    24.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularContainer(
                          image: AppAssets.googlesignin,
                          height: 20,
                          width: 20,
                          padding: 30.r,
                        ),
                        16.w.horizontalSpace,
                        CircularContainer(
                          padding: 30.r,
                          image: AppAssets.fb2,
                          height: 20,
                          width: 20,
                        ),
                        16.w.horizontalSpace,
                        CircularContainer(
                          padding: 18.r,
                          image: AppAssets.apple,
                          height: 40,
                          width: 40,
                        ),
                      ],
                    )
                  ],
                ),
                180.h.verticalSpace,
                Padding(
                  padding: EdgeInsets.only(bottom: 48.h),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => const SignUpScreen());
                    },
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Don’t have an account? ',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: 'Sign Up',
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

class CircularContainer extends StatelessWidget {
  final double height;
  final double padding;
  final double width;
  final String image;
  const CircularContainer(
      {super.key,
      required this.image,
      required this.height,
      required this.width,
      required this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0x1E000000),
              blurRadius: 16.r,
              offset: const Offset(2, 2),
            )
          ]),
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: Image(
          image: AssetImage(image),
          fit: BoxFit.scaleDown,
          height: height,
          width: width,
        ),
      ),
    );
  }
}
