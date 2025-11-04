import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:firefly/Screens/Auth/change_pass_screen.dart';
import 'package:firefly/Screens/create_profile_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:flutter/foundation.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class OtpScreen extends StatefulWidget {
  final String from;
  const OtpScreen({Key? key, required this.from}) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  void initState() {
    _controller.start();
    super.initState();
  }

  FocusNode emailFocusNode = FocusNode();

  final emailcontroller = TextEditingController();

  bool myBool = false;
  final int _duration = 60;
  final CountDownController _controller = CountDownController();

  Color fillColorone = Colors.transparent;
  Color iconColorone = Colors.grey;
  OtpFieldController otpController = OtpFieldController();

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
                      'One Time Password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Please enter OTP send to your email',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    40.h.verticalSpace,
                    //! OTP FIELDS
                    OTPTextField(
                      controller: otpController,
                      length: 4,
                      otpFieldStyle: OtpFieldStyle(
                          backgroundColor: Colors.white,
                          borderColor: Colors.white,
                          disabledBorderColor: Colors.white,
                          enabledBorderColor: Colors.white,
                          errorBorderColor: Colors.red,
                          focusBorderColor: Colors.white),
                      width: MediaQuery.of(context).size.width,
                      textFieldAlignment: MainAxisAlignment.spaceAround,
                      fieldWidth: 55.w,
                      fieldStyle: FieldStyle.box,
                      outlineBorderRadius: 200.r,
                      style: TextStyle(fontSize: 17.sp),
                      onChanged: (pin) {
                        if (kDebugMode) {
                          print("Changed: $pin");
                        }
                      },
                      onCompleted: (pin) {
                        if (kDebugMode) {
                          print("Completed: $pin");
                        }
                      },
                    ),
                    32.h.verticalSpace,
                    Center(
                      child: CircularCountDownTimer(
                        // Countdown duration in Seconds.
                        duration: _duration,

                        // Countdown initial elapsed Duration in Seconds.
                        initialDuration: 0,

                        // Controls (i.e Start, Pause, Resume, Restart) the Countdown Timer.
                        controller: _controller,

                        // Width of the Countdown Widget.
                        width: 145.w,

                        // Height of the Countdown Widget.
                        height: 145.h,

                        // Ring Color for Countdown Widget.
                        ringColor: Colors.grey[300]!,

                        // Ring Gradient for Countdown Widget.
                        ringGradient: null,

                        // Filling Color for Countdown Widget.
                        fillColor: Colors.white,

                        // Filling Gradient for Countdown Widget.
                        fillGradient: null,

                        // Background Color for Countdown Widget.
                        backgroundColor: Colors.transparent,

                        // Background Gradient for Countdown Widget.
                        backgroundGradient: null,

                        // Border Thickness of the Countdown Ring.
                        strokeWidth: 5,

                        // Begin and end contours with a flat edge and no extension.
                        strokeCap: StrokeCap.square,

                        // Text Style for Countdown Text.
                        textStyle: TextStyle(
                          fontSize: 33.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),

                        // Format for the Countdown Text.
                        textFormat: CountdownTextFormat.MM_SS,

                        // Handles Countdown Timer (true for Reverse Countdown (max to 0), false for Forward Countdown (0 to max)).
                        isReverse: false,

                        // Handles Animation Direction (true for Reverse Animation, false for Forward Animation).
                        isReverseAnimation: false,

                        // Handles visibility of the Countdown Text.
                        isTimerTextShown: true,

                        // Handles the timer start.
                        autoStart: true,

                        // This Callback will execute when the Countdown Starts.
                        onStart: () {
                          // Here, do whatever you want
                          debugPrint('Countdown Started');
                        },

                        // This Callback will execute when the Countdown Ends.
                        onComplete: () {
                          // Here, do whatever you want
                          debugPrint('Countdown Ended');
                        },

                        // This Callback will execute when the Countdown Changes.
                        onChange: (String timeStamp) {
                          // Here, do whatever you want
                          debugPrint('Countdown Changed $timeStamp');
                        },
                      ),
                    ),
                    45.h.verticalSpace,
                    CustomButtonOne(
                      onTap: () {
                        if (widget.from == AppConst.fromforgetpass) {
                          Get.to(() => const ChangePasswordScreen());
                        } else {
                          Get.to(() => const CreateProfileScreen());
                        }
                      },
                      text: "Continue",
                    )
                  ],
                ),
                200.h.verticalSpace,
                GestureDetector(
                  onTap: () {
                    _controller.restart();
                  },
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Didn’t receive code?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: ' Resend',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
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
