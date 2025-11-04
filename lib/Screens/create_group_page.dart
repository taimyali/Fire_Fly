import 'dart:io';

import 'package:firefly/resources/export_all.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';

class CreateGroupPage extends StatefulWidget {
  const CreateGroupPage({super.key});

  @override
  State<CreateGroupPage> createState() => _CreateGroupPageState();
}

class _CreateGroupPageState extends State<CreateGroupPage> {
  @override
  Widget build(BuildContext context) {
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

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: AppColors.backgroundColor,
        leading: GestureDetector(
            onTap: () {
              Get.close(1);
            },
            child: const Image(image: AssetImage(AppAssets.drawerimage))),
        actions: [
          //! NEED TO CHANGE THIS AFTER
          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.calendarHome)),
          //! NEED TO CHANGE THIS AFTER

          GestureDetector(
              onTap: () {}, child: Image.asset(AppAssets.settingHome))
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              pickImage();
              setState(() {});
            },
            child: Center(
              child: DottedBorder(
                color: Colors.teal,
                dashPattern: const [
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
                    color: const Color(0xff18908C).withOpacity(0.1),
                  ),
                  child: selectImage == null || selectImage == ""
                      ? Center(child: Image.asset(AppAssets.addImg))
                      : Image(image: FileImage(selectImage!)),
                ),
              ),
            ),
          ),
          Text(
            "Group name",
            style: TextStyle(
                color: const Color(0xff848484),
                fontSize: 16.sp,
                fontWeight: FontWeight.w500),
          )
        ],
      ).paddingSymmetric(horizontal: 24.w, vertical: 20.h),
    );
  }
}
