import 'package:firefly/Screens/add_new_account.dart';
import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/chats_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/groups_widget.dart';
import 'package:firefly/widgets/payment_tile.dart';

class ConnectAccountScreen extends StatefulWidget {
  ConnectAccountScreen({super.key});

  @override
  State<ConnectAccountScreen> createState() => _ConnectAccountScreenState();
}

class _ConnectAccountScreenState extends State<ConnectAccountScreen> {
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
            "",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "Connect Account",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.h,
                    fontWeight: FontWeight.w800),
              ),
            ),
            2.h.verticalSpace,
            Text(
              "Linked Bank Account",
              style: TextStyle(
                  color: Color(0xff707070),
                  fontSize: 14.h,
                  fontWeight: FontWeight.w500),
            ),
            Image.asset(
              AppAssets.stripe,
              height: 72.h,
              width: 150.w,
            ),
            24.h.verticalSpace,
            GestureDetector(
              onTap: () {
                Get.to(() => AddNewAccountScreen());
              },
              child: PrimaryButton(
                  title: "Connect Account", width: 268.w, isgradient: true),
            )
          ],
        ));
  }
}
