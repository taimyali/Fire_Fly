import 'package:firefly/resources/export_all.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.h,
      width: 32.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: SvgPicture.asset(
        AppAssets.cameraIcon,
        height: 15.h,
        width: 15.w,
        fit: BoxFit.scaleDown,
      ),
    );
  }
}
