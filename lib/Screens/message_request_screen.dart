import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_radio_tile.dart';
import 'package:firefly/widgets/message_req_widget.dart';

class MessageRequestScreen extends StatelessWidget {
  MessageRequestScreen({super.key});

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
          "Message Request",
          style: TextStyle(
              color: Colors.black, fontSize: 18.h, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(
                  itemCount: 6,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: ((context, index) {
                    return MessageRequestWidget(
                      age: "23 Years Old",
                      ontap1: () {
                        Get.back();
                      },
                      ontap2: () {},
                      name: "Benjamin Powell",
                      profileImg: AppAssets.profileImage,
                    );
                  })),
            ],
          ),
        ),
      ),
    );
  }
}
