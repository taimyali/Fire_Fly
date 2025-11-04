import 'package:firefly/Screens/select_contacts_page.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:firefly/widgets/chats_widget.dart';
import 'package:firefly/widgets/custom_textfield.dart';
import 'package:firefly/widgets/groups_widget.dart';

class AllChatsScreen extends StatefulWidget {
  const AllChatsScreen({super.key});

  @override
  State<AllChatsScreen> createState() => _AllChatsScreenState();
}

class _AllChatsScreenState extends State<AllChatsScreen> {
  final navigatorController = Get.put(NavigatorController());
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
              Scaffold.of(context).openDrawer();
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
      body: GetBuilder(
          init: navigatorController,
          builder: (controller) {
            return ListView(
              children: [
                //Search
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
                                "Chats",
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
                                "Groups",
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

                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 10,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return controller.isChats
                        ? const ChatsWidget()
                        : GroupsWidget();
                  },
                )
              ],
            ).paddingSymmetric(horizontal: 24.w, vertical: 20.h);
          }),
      floatingActionButton: GetBuilder<NavigatorController>(
        init: navigatorController,
        builder: (controller) {
          if (controller.isChats) {
            return const SizedBox.shrink();
          } else {
            return GestureDetector(
              onTap: () {
                Get.to(() => const SelectContacts());
              },
              child: Container(
                height: 64.h,
                width: 64.w,
                decoration: BoxDecoration(
                    color: Colors.black,
                    gradient: AppColors.secondryGradient,
                    shape: BoxShape.circle),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ).paddingOnly(bottom: 80.h),
            );
          }
        },
      ),
    );
  }
}
