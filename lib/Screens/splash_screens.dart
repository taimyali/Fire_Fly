import 'package:firefly/Screens/Auth/login_screen.dart';
import 'package:firefly/Screens/splash_screen_2.dart';

import '../resources/export_all.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const SplashScreen2()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Image(
          height: Get.height,
          width: Get.width,
          image: const AssetImage(
            AppAssets.splashscreen,
          ),
          fit: BoxFit.cover),
    );
  }
}
