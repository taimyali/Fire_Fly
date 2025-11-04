import 'package:firefly/Screens/add_new_account.dart';
import 'package:firefly/Screens/add_new_amount.dart';
import 'package:firefly/Screens/connect_account_screen.dart';
import 'package:firefly/Screens/message_request_screen.dart';
import 'package:firefly/Screens/navigator_page.dart';
import 'package:firefly/Screens/payment_history_screen.dart';
import 'package:firefly/Screens/payment_method_screen.dart';
import 'package:firefly/Screens/transfer_screen.dart';
import 'package:firefly/Screens/upcoming_events_screen.dart';
import 'package:firefly/resources/export_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      child: GetMaterialApp(
        showSemanticsDebugger: false,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          bottomNavigationBarTheme:
              BottomNavigationBarThemeData(backgroundColor: Colors.white),
          textTheme: GoogleFonts.mPlusRounded1cTextTheme(),
          useMaterial3: true,
        ),
        home: SplashScreen(),
      ),
    );
  }
}
