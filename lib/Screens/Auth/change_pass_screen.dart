import 'dart:developer';
import 'package:firefly/resources/export_all.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<ChangePasswordScreen> {
  FocusNode emailFocusNode = FocusNode();

  FocusNode passFocusNode = FocusNode();

  final cpasscontroller = TextEditingController();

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
                      'Create New Password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Enter your new password',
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
                            controller: cpasscontroller,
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
                            hint: "Re-Enter Password",
                            fillColor: fillColortwo,
                          ),
                        ),
                      ],
                    ),
                    32.h.verticalSpace,
                    const CustomButtonOne(
                      text: "Continue",
                    ),
                    48.h.verticalSpace,
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
