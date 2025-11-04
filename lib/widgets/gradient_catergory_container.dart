import 'package:firefly/resources/export_all.dart';

class GradientCategoryContainer extends StatelessWidget {
  final String name;
  const GradientCategoryContainer({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: const Alignment(-0.13, -0.99),
          end: const Alignment(0.13, 0.99),
          colors: [
            const Color(0xFF092866).withOpacity(0.10),
            const Color(0xFF188F8C).withOpacity(0.10),
            const Color(0xFF22BE3E).withOpacity(0.10)
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.r),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
                border: GradientBoxBorder(
                  gradient: LinearGradient(colors: [
                    const Color(0xFF092866).withOpacity(0.6),
                    const Color(0xFF188F8C).withOpacity(0.6),
                    const Color(0xFF22BE3E).withOpacity(0.6)
                  ]),
                  width: 1,
                ),
                shape: BoxShape.circle),
            // borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: EdgeInsets.all(1.r),
              child: Container(
                width: 30.w,
                height: 30.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.event4),
                    fit: BoxFit.cover,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          //! text
          8.w.horizontalSpace,
          SizedBox(
            width: 70.w,
            child: Text(
              name,
              maxLines: 2,
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                color: AppColors.textColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),
    );
  }
}
