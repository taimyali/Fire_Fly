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

class CreateProfileScreen extends StatefulWidget {
  const CreateProfileScreen({super.key});

  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();

  final ImagePicker picker = ImagePicker();
  // ImageProvider? _pickedImage;

  File? selectImage;
  void pickImage() async {
    final result = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      selectImage = File(result?.path ?? "");
    });
    print("selectImage ==> $selectImage");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          toolbarHeight: 100.h,
          backgroundColor: AppColors.backgroundColor,
          surfaceTintColor: AppColors.backgroundColor,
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
            "Create Profile",
            style: TextStyle(color: Color(0xff00050B), fontSize: 18.h),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 40.h.verticalSpace,x`x
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      selectImage == null
                          ? GestureDetector(
                              onTap: () {
                                pickImage();
                                setState(() {});
                              },
                              child: DottedBorder(
                                color: Colors.teal,
                                dashPattern: [
                                  6,
                                  3,
                                ],
                                borderType: BorderType.Circle,
                                strokeWidth: 1.w,
                                child: Container(
                                  height: 84.h,
                                  width: 84.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff18908C).withOpacity(0.1),
                                  ),
                                  child: Center(
                                      child: Image.asset(AppAssets.addImg)),
                                ),
                              ),
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(selectImage!),
                            ),
                      selectImage == null
                          ? GestureDetector(
                              onTap: () {
                                pickImage();
                                setState(() {});
                              },
                              child: DottedBorder(
                                color: Colors.teal,
                                dashPattern: [
                                  6,
                                  3,
                                ],
                                borderType: BorderType.Circle,
                                strokeWidth: 1.w,
                                child: Container(
                                  height: 84.h,
                                  width: 84.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff18908C).withOpacity(0.1),
                                  ),
                                  child: Center(
                                      child: Image.asset(AppAssets.addImg)),
                                ),
                              ),
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(selectImage!),
                            ),
                      selectImage == null
                          ? GestureDetector(
                              onTap: () {
                                pickImage();
                                setState(() {});
                              },
                              child: DottedBorder(
                                color: Colors.teal,
                                dashPattern: [
                                  6,
                                  3,
                                ],
                                borderType: BorderType.Circle,
                                strokeWidth: 1.w,
                                child: Container(
                                  height: 84.h,
                                  width: 84.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff18908C).withOpacity(0.1),
                                  ),
                                  child: Center(
                                      child: Image.asset(AppAssets.addImg)),
                                ),
                              ),
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(selectImage!),
                            ),
                      selectImage == null
                          ? GestureDetector(
                              onTap: () {
                                pickImage();
                                setState(() {});
                              },
                              child: DottedBorder(
                                color: Colors.teal,
                                dashPattern: [
                                  6,
                                  3,
                                ],
                                borderType: BorderType.Circle,
                                strokeWidth: 1.w,
                                child: Container(
                                  height: 84.h,
                                  width: 84.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff18908C).withOpacity(0.1),
                                  ),
                                  child: Center(
                                      child: Image.asset(AppAssets.addImg)),
                                ),
                              ),
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(selectImage!),
                            )
                    ],
                  ),
                  48.h.verticalSpace,
                  Text(
                    "Name",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: 382.w,
                    isPassword: false,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "Phone Number",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: 382.w,
                    isPassword: false,
                    keyboard: TextInputType.phone,
                  ),
                  24.h.verticalSpace,
                  Text(
                    "User Match Preferences",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  CustomTextfield(
                    widthh: 382.w,
                    isPassword: false,
                  ),
                  14.h.verticalSpace,
                  GridView.builder(
                      shrinkWrap: true,
                      itemCount: 3,
                      padding: EdgeInsets.symmetric(
                        // vertical: 10.h,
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
                            CustomTextfield(
                              widthh: 99.w,
                              isPassword: false,
                              hint: "Lorem",
                              hintstyle: TextStyle(
                                  fontSize: 16.h,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xff848484)),
                              readOnly: true,
                            ),
                            Positioned(
                              right: -5.w,
                              bottom: 73.h,
                              child: GestureDetector(
                                onTap: () {},
                                child: badges.Badge(
                                  badgeStyle: badges.BadgeStyle(
                                      badgeColor: Colors.blueGrey.shade100),
                                  badgeContent: Icon(
                                    Icons.close,
                                    color: Colors.black,
                                    size: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                  Text(
                    "Gender",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  MyDropdown(item: [
                    "Male",
                    "Female",
                  ], hintText: "Male"),
                  14.h.verticalSpace,
                  Text(
                    "Date of Birth",
                    style: TextStyle(fontSize: 16.h, color: Color(0xff848484)),
                  ).paddingOnly(left: 15.w),
                  8.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextfield(
                        widthh: 117.w,
                        isPassword: false,
                        hint: "MM",
                        keyboard: TextInputType.number,
                      ),
                      CustomTextfield(
                        widthh: 117.w,
                        isPassword: false,
                        hint: "DD",
                        keyboard: TextInputType.number,
                      ),
                      CustomTextfield(
                        widthh: 117.w,
                        isPassword: false,
                        hint: "YY",
                        keyboard: TextInputType.number,
                      ),
                    ],
                  ),
                  24.h.verticalSpace,
                  CSSPicker(
                    cityController: cityController,
                    stateController: stateController,
                    countryController: countryController,
                    cityInputDecoration: InputDecoration(
                      hintText: "City",
                      fillColor: Colors.transparent,
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Color(0xff848484),
                        // fontFamily: "Poppins, Regular",
                      ),
                      // labelText: "Country",
                      contentPadding: EdgeInsets.only(top: 5, left: 15.w),
                      labelStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff848484),
                        // fontFamily: "Poppins, Medium",
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: BorderSide(color: Color(0xffCFCFCF)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.r),
                        borderSide: BorderSide(color: Color(0xffCFCFCF)),
                      ),
                      suffixIcon: Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xffCFCFCF),
                      ),
                    ),
                    stateinputDecoration: InputDecoration(
                        hintText: "State",
                        fillColor: Colors.transparent,
                        hintStyle: TextStyle(
                          fontSize: 16.sp,
                          color: Color(0xff848484),
                          // fontFamily: "Poppins, Regular",
                        ),
                        // labelText: "Country",
                        contentPadding: EdgeInsets.only(top: 5, left: 15.w),
                        labelStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff848484),
                          // fontFamily: "Poppins, Medium",
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.r),
                          borderSide: BorderSide(color: Color(0xffCFCFCF)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.r),
                          borderSide: BorderSide(color: Color(0xffCFCFCF)),
                        ),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xffCFCFCF),
                        )),
                    countryInputDecoration: InputDecoration(
                        hintText: "United State",
                        fillColor: Colors.transparent,
                        hintStyle: TextStyle(
                          fontSize: 16.sp,
                          color: Color(0xff848484),
                          // fontFamily: "Poppins, Regular",
                        ),
                        // labelText: "Country",
                        contentPadding: EdgeInsets.only(top: 5, left: 15.w),
                        labelStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff848484),
                          // fontFamily: "Poppins, Medium",
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.r),
                          borderSide: BorderSide(color: Color(0xffCFCFCF)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.r),
                          borderSide: BorderSide(color: Color(0xffCFCFCF)),
                        ),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xffCFCFCF),
                        )),
                  ),
                  20.h.verticalSpace,
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() => MyProfileScreen());
                      },
                      child: PrimaryButton(
                        title: "Continue",
                        width: 268.w,
                        isgradient: true,
                      ),
                    ),
                  ),
                  20.h.verticalSpace
                ]),
          ),
        ));
  }
}
