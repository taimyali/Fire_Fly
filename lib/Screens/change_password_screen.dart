import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_textfield.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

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
            "Change Password",
            style: TextStyle(color: Colors.black, fontSize: 18.h),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Current Password",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                fborder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(width: 1.w, color: Colors.teal)),
                widthh: 382.w,
                isPassword: true,
                hint: "",
              ),
              32.h.verticalSpace,
              Text(
                "New Password",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                fborder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(width: 1.w, color: Colors.teal)),
                widthh: 382.w,
                isPassword: true,
                hint: "",
              ),
              24.h.verticalSpace,
              Text(
                "Confirm New Password",
                style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
              ).paddingOnly(left: 15.w),
              8.h.verticalSpace,
              CustomTextfield(
                fborder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(width: 1.w, color: Colors.teal)),
                widthh: 382.w,
                isPassword: true,
                hint: "",
              ),
            ],
          ),
        ));
  }
}
