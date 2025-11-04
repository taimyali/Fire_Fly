import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/calendar_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_radio_tile.dart';
import 'package:firefly/widgets/custom_textfield.dart';

class AddNewAmountScreen extends StatefulWidget {
  AddNewAmountScreen({super.key});

  @override
  State<AddNewAmountScreen> createState() => _AddNewAmountScreenState();
}

class _AddNewAmountScreenState extends State<AddNewAmountScreen> {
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
            "Add New Amount",
            style: TextStyle(
                color: Colors.black,
                fontSize: 18.h,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              "Add New Amount",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16.h,
                  fontWeight: FontWeight.w800),
            ),
            8.h.verticalSpace,
            Container(
              width: 382.w,
              height: 114.h,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 3,
                    offset: Offset(0, 3), // changes position of shadow
                  )
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(30
                    .r), // Optional: adjust the radius according to your design
              ),
              child: TextFormField(
                  autofocus: true,
                  style: TextStyle(
                      fontSize: 32,
                      color: Colors.teal,
                      fontWeight: FontWeight.w800),
                  textAlignVertical: TextAlignVertical.center,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    // contentPadding: EdgeInsets.symmetric(
                    //     vertical: 30.h,
                    //     horizontal: 70.w), // Adjust padding as needed
                    // labelText: 'Your Label',
                    labelStyle: TextStyle(fontSize: 32),
                    hintText: '156.06',
                    hintStyle: TextStyle(
                        fontSize: 32,
                        color: Colors.teal,
                        fontWeight: FontWeight.w800),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(8.0),

                      // decoration: InputDecoration(
                      //   hintText: 'Your Label', // Adjust the label text accordingly
                      //   labelStyle: TextStyle(fontSize: 32),

                      //   // Set the label text size
                      //   border: OutlineInputBorder(
                      //       borderSide: BorderSide.none,
                      //       borderRadius: BorderRadius.circular(
                      //           8.0)), // Optional: adjust the border radius
                    ),
                  )),
            ),
            // CalendarWidget(),

            // CustomTextfield(
            //   widthh: 382.w,
            //   isPassword: false,
            //   heightt: 114.h,
            // ),
            0.68.sh.verticalSpace,
            Center(
                child: PrimaryButton(
                    title: "Create Now", width: 268.w, isgradient: true))
          ]).paddingSymmetric(horizontal: 24.w),
        ));
  }
}
