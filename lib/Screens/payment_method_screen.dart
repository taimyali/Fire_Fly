import 'package:firefly/Screens/add_new_card_screen.dart';
import 'package:firefly/Screens/star_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_radio_tile.dart';
import 'package:firefly/widgets/message_req_widget.dart';

class PaymentMethodScreen extends StatefulWidget {
  PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedTileIndex = 0;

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
          "Payment Method",
          style: TextStyle(
              color: Colors.black, fontSize: 18.h, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
          ),
          child: Column(
            children: [
              CustomRadioListTile(
                title: 'Apple Pay',
                imagePath: AppAssets.applePay,
                value: _selectedTileIndex == 0,
                onChanged: (newValue) {
                  setState(() {
                    _selectedTileIndex = 0;
                  });
                },
              ),
              24.h.verticalSpace,
              CustomRadioListTile(
                title: 'Paypal',
                imagePath: AppAssets.payPal,
                value: _selectedTileIndex == 1,
                onChanged: (newValue) {
                  setState(() {
                    _selectedTileIndex = 1;
                  });
                },
              ),
              24.h.verticalSpace,
              CustomRadioListTile(
                title: '**** **** **** 3452',
                imagePath: AppAssets.visaPay,
                value: _selectedTileIndex == 2,
                onChanged: (newValue) {
                  setState(() {
                    _selectedTileIndex = 2;
                  });
                },
              ),
              24.h.verticalSpace,
              PaymentButton(),
              32.h.verticalSpace,
              Text(
                "100% Secure Payment",
                style: TextStyle(
                    fontSize: 14.h,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff64696C)),
              )
            ],
          )),
    );
  }
}

class PaymentButton extends StatelessWidget {
  const PaymentButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          Get.to(() => AddNewCardScreen());
        },
        child: Container(
          width: 382.w,
          height: 56.h,
          decoration: ShapeDecoration(
            shadows: [
              BoxShadow(
                color: Color(0x2D000000),
                blurRadius: 16,
                offset: Offset(3, 5),
                spreadRadius: 0,
              )
            ],
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppAssets.paymentIcon,
                height: 20.h,
                width: 20.w,
              ),
              5.w.horizontalSpace,
              Center(
                child: Text(
                  "Add New Card",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
