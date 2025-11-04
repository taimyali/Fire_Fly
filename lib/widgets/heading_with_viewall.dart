import '../resources/export_all.dart';

class HeadingWithViewAll extends StatelessWidget {
  final String title;
  final void Function()? onTap;

  const HeadingWithViewAll({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.textColor,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            'View All',
            style: TextStyle(
                color: AppColors.textColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline),
          ),
        )
      ],
    );
  }
}
