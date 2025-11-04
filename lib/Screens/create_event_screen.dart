import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:firefly/Screens/profile_screen.dart';
import 'package:firefly/resources/css_picker.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/my_dropdown.dart';
import 'package:image_picker/image_picker.dart';
import 'package:badges/badges.dart' as badges;

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  // TextEditingController cityController = TextEditingController();
  // TextEditingController stateController = TextEditingController();
  // TextEditingController countryController = TextEditingController();
  List<File> _imageFiles = [];
  // int? selectedValue;
  int? selectedValue1;
  int? selectedValue2;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFiles.add(File(pickedFile.path));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: AppColors.backgroundColor,
          title: Text(
            "Event Creation",
            style: TextStyle(fontSize: 18.h, fontWeight: FontWeight.w500),
          ),
          centerTitle: true,
          leading: GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Image(image: AssetImage(AppAssets.drawerimage))),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: ListView(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                // mainAxisAlignment: MainAxisAlignment.start,
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Event Type",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "Social Party"),
                  24.h.verticalSpace,
                  Text(
                    "Agenda",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "Meet up"),
                  24.h.verticalSpace,
                  Text(
                    "Host Type",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "Meet up"),
                  34.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Start Date",
                            style: TextStyle(
                                fontSize: 16.h, color: Color(0xff848484)),
                          ).paddingOnly(left: 15.w),
                          8.h.verticalSpace,
                          CustomTextfield(
                            widthh: 183.w,
                            isPassword: false,
                            hint: "May 16, 2023",
                            suffixIcon: Image.asset(
                              AppAssets.greyCalendarIcon,
                              color: Color(0xff848484),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "End Date",
                            style: TextStyle(
                                fontSize: 16.h, color: Color(0xff848484)),
                          ).paddingOnly(left: 15.w),
                          8.h.verticalSpace,
                          CustomTextfield(
                            widthh: 183.w,
                            isPassword: false,
                            hint: "May 16, 2023",
                            suffixIcon: Image.asset(
                              AppAssets.greyCalendarIcon,
                              color: Color(0xff848484),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Specific Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextfield(
                        widthh: 183.w,
                        isPassword: false,
                        hint: "10:00am",
                      ),
                      CustomTextfield(
                        widthh: 183.w,
                        isPassword: false,
                        hint: "03:00am",
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Category",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "Social network"),
                  24.h.verticalSpace,
                  Text(
                    "Location",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    suffixIcon: Image.asset(AppAssets.greyLocIcon),
                    hint: "London",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Age Group",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyLocIcon),
                    hint: "18+",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Person Limit",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "20"),
                  24.h.verticalSpace,
                  Text(
                    "Itinerary Section:",
                    style: TextStyle(
                        fontSize: 16.h,
                        color: Color(0xff00050B),
                        fontWeight: FontWeight.w600),
                  ).paddingOnly(left: 15.w),
                  24.h.verticalSpace,
                  Text(
                    "Date",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "May 16, 2023",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Event Start",
                  ),
                  24.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Break Time",
                  ),
                  24.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Lunch Time",
                  ),
                  16.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 114.w,
                        height: 32.h,
                        decoration: ShapeDecoration(
                          gradient: AppColors.secondryGradient,

                          // color: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          shadows: const [
                            //   BoxShadow(
                            //     color: Color(0x2D000000),
                            //     blurRadius: 16,
                            //     offset: Offset(8, 8),
                            //     spreadRadius: 0,
                            //   )
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 16.sp),
                              Text(
                                "Add More",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 0.06,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Date",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "May 16, 2023",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Event Start",
                  ),
                  16.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 114.w,
                        height: 32.h,
                        decoration: ShapeDecoration(
                          gradient: AppColors.secondryGradient,

                          // color: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          shadows: const [
                            //   BoxShadow(
                            //     color: Color(0x2D000000),
                            //     blurRadius: 16,
                            //     offset: Offset(8, 8),
                            //     spreadRadius: 0,
                            //   )
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 16.sp),
                              Text(
                                "Add More",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 0.06,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Date",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "May 16, 2023",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Event Start",
                  ),
                  16.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 114.w,
                        height: 32.h,
                        decoration: ShapeDecoration(
                          gradient: AppColors.secondryGradient,

                          // color: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          shadows: const [
                            //   BoxShadow(
                            //     color: Color(0x2D000000),
                            //     blurRadius: 16,
                            //     offset: Offset(8, 8),
                            //     spreadRadius: 0,
                            //   )
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 16.sp),
                              Text(
                                "Add More",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 0.06,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Date",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "May 16, 2023",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Time",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "06:30 PM",
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Note",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: Get.width,
                    isPassword: false,
                    // suffixIcon: Image.asset(AppAssets.greyCalendarIcon),
                    hint: "Event Start",
                  ),
                  16.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 114.w,
                        height: 32.h,
                        decoration: ShapeDecoration(
                          gradient: AppColors.secondryGradient,

                          // color: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                          shadows: const [
                            //   BoxShadow(
                            //     color: Color(0x2D000000),
                            //     blurRadius: 16,
                            //     offset: Offset(8, 8),
                            //     spreadRadius: 0,
                            //   )
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 16.sp),
                              Text(
                                "Add More",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 0.06,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  32.h.verticalSpace,
                  Divider(
                    color: Color(0xffCFCFCF),
                    indent: 15.w,
                    endIndent: 15.w,
                  ),
                  18.h.verticalSpace,
                  Container(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        CustomRadioRow<int>(
                            value: 1,
                            groupValue: selectedValue1,
                            onChanged: (value) {
                              setState(() {
                                selectedValue1 = value;
                              });
                            },
                            title: 'Public Event'),
                        40.w.horizontalSpace,
                        CustomRadioRow<int>(
                          value: 2,
                          groupValue: selectedValue1,
                          onChanged: (value) {
                            setState(() {
                              selectedValue1 = value;
                            });
                          },
                          title: 'Private Event',
                        ),
                      ],
                    ),
                  ),
                  16.h.verticalSpace,
                  GestureDetector(
                    onTap: () async {
                      await _pickImage();
                      setState(() {});
                      print("Helloooooooooooooooooooooooooooo${_imageFiles}");
                    },
                    child: Container(
                      width: 382.w,
                      height: 88.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        // color: Color(0xff00006A),
                      ),
                      child: DottedBorder(
                        borderType: BorderType.RRect,
                        radius: Radius.circular(30.r),
                        dashPattern: [4, 4, 4],
                        color: Colors.teal.shade200,
                        strokeWidth: 1.w,
                        child: Center(
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 90.w),
                                  child: Image.asset(
                                    AppAssets.addImg,
                                    scale: 1,
                                  ),
                                ),
                                SizedBox(
                                  width: 17.w,
                                ),
                                Text(
                                  "Add Photos",
                                  style: GoogleFonts.abel(
                                    color: Colors.white,
                                    fontSize: 18.sp,
                                  ),
                                ),
                              ]),
                        ),
                      ),
                    ),
                  ),
                  24.h.horizontalSpace,

                  30.verticalSpace,
                  GridView.builder(
                    shrinkWrap: true,
                    itemCount: _imageFiles.length,
                    padding: EdgeInsets.symmetric(
                      vertical: 10.h,
                      horizontal: 10.w,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 1,
                      crossAxisCount: 4,
                      crossAxisSpacing: 10.w,
                    ),
                    itemBuilder: (context, index) {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 122.h,
                            width: 122.w,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: FileImage(
                                  File(_imageFiles[index].path),
                                ),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                          Positioned(
                            right: -10.w,
                            bottom: 80.h,
                            child: GestureDetector(
                              onTap: () {
                                _imageFiles.removeAt(index);
                                setState(() {});
                              },
                              child: badges.Badge(
                                badgeStyle: badges.BadgeStyle(
                                    badgeColor: Colors.teal.withOpacity(0.1)),
                                badgeContent: Icon(
                                  Icons.close,
                                  color: Colors.black,
                                  size: 15,
                                ),
                              ),
                            ),
                          ),
                          20.h.verticalSpace,
                        ],
                      );
                    },
                  ),

                  // 900.h.verticalSpace,
                ]).paddingOnly(bottom: 100.h)));
  }
}

class GradientRadio extends StatelessWidget {
  final double size;
  final bool isSelected;
  final ValueChanged<bool>? onChanged;

  GradientRadio({
    required this.size,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onChanged != null) {
          onChanged!(true);
        }
      },
      child: Container(
        // margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? Colors.white : Colors.transparent,
            border: Border.all(
                width: 1.w,
                color: isSelected ? Colors.teal : Colors.transparent)
            // gradient: AppColors.secondryGradient,
            ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isSelected
                  ? AppColors.secondryGradient
                  : LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.transparent
                      ], // Gradient colors when not selected
                    ),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : Colors.grey, // Border color when not selected
                width: 2.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomRadioRow<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? title;

  CustomRadioRow({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    bool isSelected = value == groupValue;

    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () {
            if (onChanged != null && value != groupValue) {
              onChanged!(value);
            }
          },
          child: GradientRadio(
            size: 20.0,
            isSelected: isSelected,
            onChanged: (bool? selected) {
              if (selected != null && selected) {
                onChanged?.call(value);
              }
            },
          ),
        ),
        SizedBox(width: 8.0), // Add some space between radio buttons and title
        title != null
            ? Text(
                title!,
                style: TextStyle(
                    color: isSelected ? Colors.black : Colors.grey,
                    fontSize: 16.h,
                    fontWeight: FontWeight.w400),
              )
            : SizedBox(),
      ],
    );
  }
}
