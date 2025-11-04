import 'package:firefly/resources/app_colors.dart';
import 'package:firefly/resources/export_all.dart';

// 0xFF848484
class PrimaryButton extends StatelessWidget {
  final bool isgradient;
  final String title;
  final double width;
  const PrimaryButton(
      {super.key,
      required this.title,
      required this.width,
      required this.isgradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 56.h,
      decoration: BoxDecoration(
        border: Border.all(
            color: isgradient ? Colors.transparent : AppColors.headinggreyColor,
            width: 1.w),

        gradient: isgradient
            ? AppColors.secondryGradient
            : const LinearGradient(
                colors: [
                  Color.fromARGB(0, 255, 0, 0),
                  Color.fromARGB(0, 255, 0, 0),
                  Color.fromARGB(0, 255, 0, 0)
                ],
              ),

        // color: Colors.transparent,
        borderRadius: BorderRadius.circular(100.r),
      ),
      // shadows: const [
      //   BoxShadow(
      //     color: Color(0x2D000000),
      //     blurRadius: 16,
      //     offset: Offset(8, 8),
      //     spreadRadius: 0,
      //   )
      // ],

      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: isgradient ? Colors.white : AppColors.headinggreyColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            height: 0.06,
          ),
        ),
      ),
    );
  }
}
