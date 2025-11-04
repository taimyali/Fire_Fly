import 'dart:developer';

import 'package:firefly/resources/export_all.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  FocusNode emailFocusNode = FocusNode();

  final emailcontroller = TextEditingController();

  bool myBool = false;

  Color fillColorone = Colors.transparent;
  Color iconColorone = Colors.grey;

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
                      'Forgot Password?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'have you forgotten your password?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    40.h.verticalSpace,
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
                    32.h.verticalSpace,
                    CustomButtonOne(
                      text: "Continue",
                      onTap: () {
                        Get.to(() => OtpScreen(
                              from: AppConst.fromforgetpass,
                            ));
                      },
                    ),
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
