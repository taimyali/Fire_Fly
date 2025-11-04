import '../resources/export_all.dart';

class CustomTextfield extends StatefulWidget {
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
  final TextStyle? hintstyle;
  final double? heightt;
  final int? maxlines;
  final InputBorder? fborder;
  final InputBorder? eborder;
  final TextInputType? keyboard;
  bool? isEnabled;
  FocusNode? focus;
  CustomTextfield(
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
      this.onTap,
      this.hintstyle
      // required this.labelText,
      })
      : super(key: key);

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool isObes = false;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.widthh,
      height: widget.heightt,
      child: TextFormField(
        //  suffixIcon: widget.suffixIcon,
        // textAlign: TextAlign.center,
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
          // alignLabelWithHint: true, // Align label with hint text
          hintTextDirection: TextDirection.ltr,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          filled: true,
          enabled: true,
          fillColor: _isFocused ? Colors.white : Colors.transparent,

          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.isPassword == true
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      isObes = !isObes;
                    });
                  },
                  child: Icon(
                    isObes == false
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color:
                        (widget.isEnabled ?? false) ? Colors.teal : Colors.grey,
                    size: 22.r,
                  ),
                )
              : widget.suffixIcon,

          labelText: widget.text,
          hintText: widget.hint,
          labelStyle: TextStyle(
            fontSize: 12.sp,
          ),
          hintStyle: widget.hintstyle ??
              TextStyle(
                color: Colors.blueGrey,
                fontSize: 14.sp,
              ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xffCFCFCF), width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(30.r)),
          ),
          focusedBorder: widget.fborder ??
              OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffCFCFCF), width: 1.w),
                borderRadius: BorderRadius.all(Radius.circular(30.r)),
              ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xffCFCFCF), width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(30.r)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xffCFCFCF), width: 1.w),
            borderRadius: BorderRadius.all(Radius.circular(30.r)),
          ),
        ),
      ),
    );
  }
}
