import 'package:firefly/Screens/add_member_page.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/new_group_widget.dart';

class SelectContacts extends StatelessWidget {
  const SelectContacts({super.key});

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
          GestureDetector(
            onTap: () {
              Get.to(() => const AddMemberPage());
            },
            child: Row(
              children: [
                Container(
                  height: 58.h,
                  width: 58.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.secondryGradient,
                  ),
                  child: const Image(
                      image: AssetImage('assets/images/people.png')),
                ),
                12.w.horizontalSpace,
                Text(
                  "New Group",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp),
                )
              ],
            ),
          ),
          16.h.verticalSpace,
          const Divider(
            color: Color(0xffCFCFCF),
          ),
          16.h.verticalSpace,
          ListView.builder(
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return const NewGroupWidget();
            },
          )
        ],
      ).paddingSymmetric(horizontal: 24.w, vertical: 20.h),
    );
  }
}
