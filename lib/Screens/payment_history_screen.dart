import 'package:firefly/Screens/connect_account_screen.dart';
import 'package:firefly/Screens/custom_drawer_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/chats_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/groups_widget.dart';
import 'package:firefly/widgets/payment_tile.dart';

class PaymentHistoryScreen extends StatefulWidget {
  PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  bool myBool = false;
  final navigatorController = Get.put(NavigatorController());
  // final bottomController = Get.put(NavigatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FFFF),
      appBar: AppBar(
        toolbarHeight: 100.h,
        backgroundColor: Color(0xffF9FFFF),
        surfaceTintColor: Color(0xffF9FFFF),
        leading: GestureDetector(
          onTap: () {
            // navigatorController.setCurrentBottom(0);
            Get.back();
            // Get.to(() => NavigatorPage());
          },
          child: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: SvgPicture.asset(
              AppAssets.backButton,
              fit: BoxFit.scaleDown,
            ),
          ),
        ),
        title: Text(
          "Payment History",
          style: TextStyle(
              color: Colors.black, fontSize: 18.h, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: GetBuilder(
          init: navigatorController,
          builder: (controller) {
            return ListView(
              children: [
                //Search

                //Chats / Groups

                Container(
                    padding: EdgeInsets.all(4.r),
                    height: 56.h,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(
                        color: Colors.grey,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            controller.setchats(true);
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                gradient: controller.isChats
                                    ? AppColors.secondryGradient
                                    : null,
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              width: 168.w,
                              child: Center(
                                  child: Text(
                                "Earnings",
                                style: TextStyle(
                                    color: controller.isChats
                                        ? Colors.white
                                        : const Color(0xff848484),
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600),
                              ))),
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.setchats(false);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: controller.isChats
                                  ? null
                                  : AppColors.secondryGradient,
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                            width: 168.w,
                            child: Center(
                              child: Text(
                                "Payments",
                                style: TextStyle(
                                    color: controller.isChats
                                        ? const Color(0xff848484)
                                        : Colors.white,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )),
                16.h.verticalSpace,
                controller.isChats
                    ? Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$156.06",
                                style: TextStyle(
                                    color: Color(0xff18908C),
                                    fontSize: 32.sp,
                                    fontWeight: FontWeight.w800),
                              ),
                              Text(
                                "Total Balance",
                                style: TextStyle(
                                    color: Color(0xff949494),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          16.h.verticalSpace,
                          GradientDividerWidget(),
                          16.h.verticalSpace,
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return PaymentTileWidget(
                                color: Color(0xff197E9C),
                                date: "10-11-2023",
                                detail: "payed for Josh Birthday event",
                                profileImg: AppAssets.profileImage,
                                price: '\$45.00',
                                time: "5:34 PM",
                                status: "Payment Recieved",
                              );
                            },
                          ),
                          70.h.verticalSpace,
                          Center(
                              child: GestureDetector(
                            onTap: () {
                              Get.to(() => ConnectAccountScreen());
                            },
                            child: PrimaryButton(
                                title: "Transfer",
                                width: 268.w,
                                isgradient: true),
                          ))
                        ],
                      )
                    : Column(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return PaymentTileWidget(
                                color: Color(0xff635BFF),
                                date: "10-11-2023",
                                detail: "payed for Josh Birthday event",
                                profileImg: AppAssets.stripe,
                                price: '\$45.00',
                                time: "5:34 PM",
                                status: "Payment Sent",
                              );
                            },
                          )
                        ],
                      ),
              ],
            ).paddingSymmetric(horizontal: 24.w, vertical: 20.h);
          }),
    );
  }
}
