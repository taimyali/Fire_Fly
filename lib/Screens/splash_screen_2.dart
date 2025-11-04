import 'package:firefly/Screens/Auth/login_screen.dart';

import '../resources/export_all.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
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
            AppAssets.splashScreen2,
          ),
          fit: BoxFit.cover),
    );
  }
}
