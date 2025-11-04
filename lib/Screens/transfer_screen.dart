import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_radio_tile.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/my_dropdown.dart';

class TransferScreen extends StatefulWidget {
  TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  bool myBool = false;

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
            "Transfer",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Column(children: [
          CustomRadioListTile(
            title: "Stripe",
            imagePath: AppAssets.stripeSmall,
            value: _selectedTileIndex == 0,
            onChanged: (newValue) {
              setState(() {
                _selectedTileIndex = 0;
              });
            },
          ),
          24.h.verticalSpace,
          CustomRadioListTile(
            title: "American Express",
            imagePath: AppAssets.americanExpress,
            value: _selectedTileIndex == 1,
            onChanged: (newValue) {
              setState(() {
                _selectedTileIndex = 1;
              });
            },
          ),
          0.68.sh.verticalSpace,
          Center(
              child: PrimaryButton(
                  title: "Create Now", width: 268.w, isgradient: true))
        ]).paddingSymmetric(horizontal: 20.w));
  }
}
