import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/Screens/payment_history_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/bottom_sheets_widgets.dart';
import 'package:firefly/widgets/chats_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/groups_widget.dart';
import 'package:firefly/widgets/my_dropdown.dart';
import 'package:firefly/widgets/payment_tile.dart';

class AddNewAccountScreen extends StatefulWidget {
  AddNewAccountScreen({super.key});

  @override
  State<AddNewAccountScreen> createState() => _AddNewAccountScreenState();
}

class _AddNewAccountScreenState extends State<AddNewAccountScreen> {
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
            "Add New Account",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Name",
              style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
            ).paddingOnly(left: 15.w),
            8.h.verticalSpace,
            CustomTextfield(
              fborder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.r),
                  borderSide: BorderSide(width: 1.w, color: Colors.teal)),
              widthh: 382.w,
              isPassword: false,
              hint: "James Robert",
            ),
            32.h.verticalSpace,
            Text(
              "Email Address",
              style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
            ).paddingOnly(left: 15.w),
            8.h.verticalSpace,
            CustomTextfield(
              fborder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.r),
                  borderSide: BorderSide(width: 1.w, color: Colors.teal)),
              widthh: 382.w,
              isPassword: false,
              hint: "JamesRobert123@gmail.com",
            ),
            24.h.verticalSpace,
            Text(
              "Account Number",
              style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
            ).paddingOnly(left: 15.w),
            8.h.verticalSpace,
            CustomTextfield(
              fborder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.r),
                  borderSide: BorderSide(width: 1.w, color: Colors.teal)),
              widthh: 382.w,
              isPassword: false,
              hint: "**** **** **** ***3",
            ),
            24.h.verticalSpace,
            Text(
              "Currency",
              style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
            ).paddingOnly(left: 15.w),
            8.h.verticalSpace,
            MyDropdown(item: ["1", "2", "3"], hintText: "Select Currency"),
            0.35.sh.verticalSpace,
            Center(
                child: GestureDetector(
              onTap: () {
                primaryBottomSheets(
                  context,
                  "Congratulations",
                  "Stripe has been connected\nSuccessfully",
                  "Go Back",
                  () {
                    // Get.clearRouteTree();
                    Get.close(3);
                  },
                );
              },
              child: PrimaryButton(
                  title: "Create Now", width: 268.w, isgradient: true),
            ))
          ],
        ).paddingSymmetric(horizontal: 20.w));
  }
}
