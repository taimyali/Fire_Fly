import 'package:firefly/resources/export_all.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class CustomButtonOne extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  const CustomButtonOne({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 268.w,
          height: 56.h,
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: Center(
            child: GradientText(
              text,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
              ),
              gradientDirection: GradientDirection.ttb,
              gradientType: GradientType.linear,
              radius: 2.5,
              colors: const [
                Color(0xFF092866),
                Color(0xFF188F8C),
                Color(0xFF22BE3E)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
