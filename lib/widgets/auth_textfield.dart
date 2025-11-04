import 'package:firefly/resources/app_colors.dart';
import 'package:firefly/resources/export_all.dart';

extension extString on String {
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  bool get isValidName {
    final nameRegExp =
        RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isNotNull {
    // ignore: unrelated_type_equality_checks
    return this != 0;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

class AuthTextField extends StatefulWidget {
  final submit;
  final double? widthh;
  double? labelfont;
  void Function()? onTap;
  bool readOnly;
  String? text;
  Color? fillColor;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final bool isPassword;
  // final labelText;
  final Widget? prefixIcon;
  final String? hint;
  double? fontsize;

  final IconData? icon;
  final double? heightt;
  final int? maxlines;
  final InputBorder? fborder;
  final InputBorder? eborder;
  final TextInputType? keyboard;
  bool? isEnabled;
  FocusNode? focus;
  AuthTextField(
      {Key? key,
      this.readOnly = false,
      this.labelfont,
      this.submit,
      this.fontsize,
      this.text,
      this.fillColor,
      this.controller,
      this.hint,
      this.validator,
      this.icon,
      this.suffixIcon,
      required this.widthh,
      required this.isPassword,
      this.prefixIcon,
      this.heightt,
      this.maxlines,
      this.fborder,
      this.eborder,
      this.keyboard,
      this.focus,
      this.isEnabled,
      this.onTap
      // required this.labelText,
      })
      : super(key: key);

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool isObes = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.widthh,
      height: widget.heightt,
      child: TextFormField(
        validator: widget.validator,
        readOnly: widget.readOnly,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        controller: widget.controller,
        onTap: widget.onTap,
        focusNode: widget.focus,
        maxLines: widget.maxlines ?? 1,
        obscureText: widget.isPassword == true ? isObes : false,
        cursorColor: Colors.black,
        keyboardType: widget.keyboard,
        style: TextStyle(
          fontSize: 14.sp,
          color: Colors.black,
        ),
        enabled: true,
        decoration: InputDecoration(
          alignLabelWithHint: true, // Align label with hint text

          floatingLabelBehavior: FloatingLabelBehavior.always,
          filled: true,
          enabled: true,
          fillColor: widget.fillColor ?? Colors.white,
          prefixIcon: widget.prefixIcon,
          labelText: widget.text,
          hintText: widget.hint,

          labelStyle: TextStyle(
            fontSize: 12.sp,
          ),
          hintStyle: TextStyle(
            color: Colors.blueGrey,
            fontSize: 14.sp,
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(100.r)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(100.r)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(100.r)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.whiteColor, width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(100.r)),
          ),
        ),
      ),
    );
  }
}
