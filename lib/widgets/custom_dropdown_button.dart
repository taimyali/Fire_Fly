import 'package:firefly/resources/export_all.dart';

class CustomDropDownButton extends StatefulWidget {
  final List<String> item;
  String? selectedValue;
  final String hintText;
  CustomDropDownButton(
      {super.key,
      required this.item,
      this.selectedValue,
      required this.hintText});

  @override
  State<CustomDropDownButton> createState() => _CustomDropDownButtonState();
}

class _CustomDropDownButtonState extends State<CustomDropDownButton> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent, width: 1.w),
          borderRadius: BorderRadius.all(Radius.circular(26.r)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent, width: 1.w),
          borderRadius: BorderRadius.all(Radius.circular(26.r)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent, width: 1.w),
          borderRadius: BorderRadius.all(Radius.circular(26.r)),
        ),
        // Add Horizontal padding using menuItemStyleData.padding so it matches
        // the menu padding when button's width is not specified.
        contentPadding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white, width: 1.w),
          borderRadius: BorderRadius.all(Radius.circular(26.r)),
        ),
        // Add more decoration..
      ),
      hint: Text(
        widget.hintText,
        style: TextStyle(fontSize: 14.sp),
      ),
      value: widget.selectedValue,
      items: widget.item
          .map((item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 14.sp,
                  ),
                  maxLines: 1,
                ),
              ))
          .toList(),
      onSaved: (value) {
        setState(() {
          widget.selectedValue = value.toString();
        });
      },
      onChanged: (value) {
        setState(() {
          widget.selectedValue = value;
        });
      },
      buttonStyleData: const ButtonStyleData(
        padding: EdgeInsets.only(right: 8),
      ),
      iconStyleData: IconStyleData(
        icon: const Icon(
          Icons.keyboard_arrow_down_outlined,
          color: Colors.grey,
        ),
        iconSize: 24.sp,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(26.r)),
            color: Colors.white,
            border: Border.all(color: Colors.white, width: 1.w)),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
