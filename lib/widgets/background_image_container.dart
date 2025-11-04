import '../resources/export_all.dart';

class BackgroundImageContainer extends StatelessWidget {
  final Widget child;

  const BackgroundImageContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: const BoxDecoration(
          image: DecorationImage(
        image: AssetImage(AppAssets.bgimage),
        fit: BoxFit.fill,
      )),
      child: child,
    );
  }
}
