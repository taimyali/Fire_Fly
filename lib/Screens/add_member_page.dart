import 'package:firefly/Screens/create_group_page.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/add_member_widget.dart';
import 'package:firefly/widgets/custom_button.dart';
import 'package:firefly/widgets/custom_textfield.dart';

class AddMemberPage extends StatelessWidget {
  const AddMemberPage({super.key});

  @override
  Widget build(BuildContext context) {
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: GestureDetector(
        onTap: () {
          Get.to(() => const CreateGroupPage());
        },
        child: PrimaryButton(title: "Next", width: 268.w, isgradient: true)
            .paddingOnly(bottom: 30.h),
      ),
      body: ListView(
        children: [
          CustomTextfield(
            hint: "Search for....",
            prefixIcon: SvgPicture.asset(
              AppAssets.searchicon,
              height: 5.h,
              width: 5.w,
            ).paddingAll(17.h),
            widthh: Get.width,
            fillColor: Colors.white,
            isPassword: false,
          ),
          16.h.verticalSpace,
          ListView.builder(
            shrinkWrap: true,
            itemCount: 3,
            itemBuilder: (context, index) {
              return const AddMemberWidget(
                istrue: true,
              );
            },
          )
        ],
      ).paddingSymmetric(horizontal: 24.w, vertical: 20.h),
    );
  }
}
