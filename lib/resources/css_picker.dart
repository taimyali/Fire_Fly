import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
part "css.dart";

// ignore: must_be_immutable
class CSSPicker extends StatelessWidget {
  final double horizontalPadding;
  TextEditingController? countryController;
  TextEditingController stateController;
  TextEditingController cityController;
  InputDecoration? stateinputDecoration;
  InputDecoration? countryInputDecoration;
  InputDecoration? cityInputDecoration;

  CSSPicker({
    super.key,
    this.horizontalPadding = 0,
    this.countryController,
    required this.stateController,
    required this.cityController,
    this.countryInputDecoration,
    this.stateinputDecoration,
    this.cityInputDecoration,
  });
  final List cityList = [];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        children: [
          TextFormField(
            readOnly: true,
            onTap: () {},
            controller: countryController,
            maxLines: 1,
            style: TextStyle(
                overflow: TextOverflow.ellipsis,
                color: Color(0xff848484),
                fontSize: 16.sp),
            decoration: countryInputDecoration ??
                InputDecoration(
                  suffixIcon: Icon(Icons.keyboard_arrow_down,
                      size: 25, color: Color(0xffCFCFCF)),
                  hintText: 'USA',
                  hintStyle: TextStyle(color: Colors.white),
                  isDense: true,
                  filled: true,
                  prefixIcon: Icon(
                    Icons.flag,
                    color: Colors.white,
                  ),
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 0, color: Colors.transparent),
                  ),
                ),
          ),
          15.verticalSpace,
          Row(
            children: [
              Expanded(
                child: StatefulBuilder(builder: (context, _setState) {
                  return TextField(
                    style: TextStyle(color: Color(0xff848484), fontSize: 16.sp),
                    readOnly: true,
                    onTap: () async {
                      await _showStateDialog(context).then((value) {
                        if (value is Map<String, dynamic>) {
                          stateController.text = value['name'] as String? ?? '';
                          final List _tempStateList = value['city'] ?? [];
                          cityList.clear();
                          cityController.text = '';
                          for (var element in _tempStateList) {
                            cityList.add(element['name'] as String? ?? '');
                          }
                          _setState(() {});
                        }
                      });
                    },
                    controller: stateController,
                    decoration: stateinputDecoration ??
                        InputDecoration(
                          suffixIcon: Icon(Icons.keyboard_arrow_down,
                              size: 25, color: Color(0xffCFCFCF)),
                          hintText: 'State',
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                BorderSide(width: 0, color: Colors.transparent),
                          ),
                        ),
                  );
                }),
              ),
              10.horizontalSpace,
              Expanded(
                child: StatefulBuilder(builder: (context, _setState) {
                  return TextField(
                    style: TextStyle(color: Color(0xff848484), fontSize: 16.sp),
                    readOnly: true,
                    onTap: () async {
                      if (cityList.isNotEmpty) {
                        await _showCityDialog(context).then((value) {
                          if (value is String) {
                            cityController.text = value;
                            _setState(() {});
                          }
                        });
                      } else {
                        Get.snackbar('Required', 'Please select state first.',
                            colorText: Colors.white);
                      }
                    },
                    controller: cityController,
                    decoration: cityInputDecoration ??
                        InputDecoration(
                          suffixIcon: Icon(Icons.keyboard_arrow_down,
                              size: 25, color: Color(0xffCFCFCF)),
                          hintText: 'City',
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                BorderSide(width: 0, color: Colors.transparent),
                          ),
                        ),
                  );
                }),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future _showStateDialog(BuildContext context) async {
    return await showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (_context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              height: 0.55.sh,
              width: 0.9.sh,
              padding:
                  EdgeInsets.only(top: 25, left: 20, right: 20, bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'States',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  15.verticalSpace,
                  SizedBox(
                    height: 0.4.sh,
                    child: ListView.builder(
                      itemCount: _stateList.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {
                                Navigator.pop(context, _stateList[index]);
                              },
                              child: Row(
                                children: [
                                  Text(_stateList[index]['name'] as String? ??
                                      ""),
                                ],
                              ),
                            ),
                            Divider(),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future _showCityDialog(BuildContext context) async {
    return await showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (_context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              height: 0.55.sh,
              width: 0.9.sh,
              padding:
                  EdgeInsets.only(top: 25, left: 20, right: 20, bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Cities',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  15.verticalSpace,
                  SizedBox(
                    height: 0.4.sh,
                    child: ListView.builder(
                      itemCount: cityList.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {
                                Navigator.pop(context, cityList[index]);
                              },
                              child: Row(
                                children: [
                                  Text(cityList[index]),
                                ],
                              ),
                            ),
                            Divider(),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
