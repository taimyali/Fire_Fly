import 'package:firefly/resources/export_all.dart';
import 'package:flutter/material.dart';

class CustomRadioListTile extends StatefulWidget {
  final String title;
  final String imagePath;
  final bool value;
  final Function(bool?) onChanged;

  const CustomRadioListTile({
    Key? key,
    required this.title,
    required this.imagePath,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  _CustomRadioListTileState createState() => _CustomRadioListTileState();
}

class _CustomRadioListTileState extends State<CustomRadioListTile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: Container(
        height: 56.h,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.r),
          // shape: BoxShape.circle,
          border: Border.all(
            color: widget.value ? Colors.teal : Colors.grey,
            width: 2.0,
          ),
          color: widget.value ? Colors.white : Colors.transparent,
        ),
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.all(8.0),
              width: 60,
              height: 60,
              // decoration: BoxDecoration(
              //   // shape: BoxShape.circle,
              //   border: Border.all(
              //     color: widget.value ? Colors.teal : Colors.grey,
              //     width: 2.0,
              //   ),
              //   color:
              //       widget.value ? Colors.teal : Colors.grey.withOpacity(0.2),
              // ),
              child: Image.asset(
                widget.imagePath,
                fit: BoxFit.scaleDown,
              ),
            ),
            Expanded(
              child: Text(
                widget.title,
                style: TextStyle(
                  color: widget.value ? Colors.black : Colors.grey,
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Radio<bool>(
              value: widget.value,
              groupValue: true,
              onChanged: widget.onChanged,
              activeColor: Colors.teal,
              fillColor: MaterialStateProperty.resolveWith((states) {
                // active
                if (states.contains(MaterialState.selected)) {
                  return Colors.teal;
                }
                // inactive
                return Colors.grey.shade600;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
