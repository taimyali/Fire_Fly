// import 'package:firefly/resources/export_all.dart';
// import 'package:table_calendar/table_calendar.dart';

// // import 'package:syncfusion_flutter_datepicker/datepicker.dart';

// // class CalendarWidget extends StatefulWidget {
// //   const CalendarWidget({super.key});

// //   @override
// //   State<CalendarWidget> createState() => _CalendarWidgetState();
// // }

// // class _CalendarWidgetState extends State<CalendarWidget> {
// //   void _onSelectionChanged(DateRangePickerSelectionChangedArgs args) {
// //     setState(() {
// //       if (args.value is PickerDateRange) {
// //       } else if (args.value is DateTime) {
// //       } else if (args.value is List<DateTime>) {
// //       } else {}
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return SfDateRangePicker(
// //       initialSelectedDate: DateTime.now(),
// //       headerStyle: DateRangePickerHeaderStyle(
// //         textStyle: TextStyle(
// //           fontSize: 21.h,
// //           fontWeight: FontWeight.w500,
// //         ),
// //         textAlign: TextAlign.center,
// //       ),
// //       headerHeight: 70.h,

// //       selectionTextStyle: TextStyle(fontSize: 15.h),
// //       todayHighlightColor: Colors.yellow,
// //       initialDisplayDate: DateTime.utc(2024, 03, 03),
// //       selectionShape: DateRangePickerSelectionShape.circle,
// //       startRangeSelectionColor: Colors.teal,
// //       endRangeSelectionColor: Colors.yellow,
// //       // rangeSelectionColor: grayColor.withOpacity(0.3.r),
// //       onSelectionChanged: _onSelectionChanged,
// //       selectionMode: DateRangePickerSelectionMode.multiple,
// //     );
// //   }
// // }
// // import 'package:flutter/material.dart';
// // import 'package:table_calendar/table_calendar.dart';

// class CalendarWidget extends StatefulWidget {
//   const CalendarWidget({Key? key}) : super(key: key);

//   @override
//   State<CalendarWidget> createState() => _CalendarWidgetState();
// }

// class _CalendarWidgetState extends State<CalendarWidget> {
//   Map<DateTime, List<Color>>? _events;

//   @override
//   void initState() {
//     super.initState();
//     _events = {};
//   }

//   @override
//   Widget build(BuildContext context) {
//     return TableCalendar(
//       focusedDay: DateTime.now(),
//       firstDay: DateTime.now(),
//       lastDay: DateTime.utc(2024, 3, 31),
//       startingDayOfWeek: StartingDayOfWeek.monday,
//       calendarBuilders: CalendarBuilders(
//         selectedBuilder: (context, date, events) {
//           List<Color> colors = _events![date] ?? [Colors.blue];
//           return Container(
//             margin: const EdgeInsets.all(4.0),
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: colors.length == 1 ? colors[0] : null,
//               gradient: colors.length > 1
//                   ? LinearGradient(
//                       colors: colors,
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     )
//                   : null,
//             ),
//             child: Text(
//               date.day.toString(),
//               style: TextStyle(color: Colors.white),
//             ),
//           );
//         },
//       ),
//       onDaySelected: (
//         date,
//         events,
//       ) {
//         setState(() {
//           final List<Color> colors = _events![date] ?? [];
//           if (colors.length >= 3) {
//             colors.clear();
//           }
//           colors.addAll([Colors.green, Colors.yellow, Colors.teal]);
//           _events![date] = colors;
//         });
//       },
//     );
//   }
// }



// // class CalendarWidgetState extends State<CalendarWidget> {
// //   // CalendarController _calendarController;
// //   Map<DateTime, List<Color>>? _events;

// //   @override
// //   void initState() {
// //     super.initState();
// //     // _calendarController = CalendarController();
// //     _events = {};
// //   }

// //   @override
// //   void dispose() {
// //     // _calendarController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return TableCalendar(
// //       focusedDay: DateTime.now(),
// //       firstDay: DateTime.now(),
// //       lastDay: DateTime.now(),
// //       // calendarController: _calendarController,
// //       // eventLoader: (day) => _events[day] ,
// //       // events: _events,
// //       startingDayOfWeek: StartingDayOfWeek.monday,
// //       calendarBuilders: CalendarBuilders(
// //         selectedBuilder: (context, date, events) {
// //           List<Color> colors = _events![date] ?? [Colors.blue];
// //           return Container(
// //             margin: const EdgeInsets.all(4.0),
// //             alignment: Alignment.center,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: colors.length == 1 ? colors[0] : null,
// //               gradient: colors.length > 1
// //                   ? LinearGradient(
// //                       colors: colors,
// //                       begin: Alignment.topCenter,
// //                       end: Alignment.bottomCenter,
// //                     )
// //                   : null,
// //             ),
// //             child: Text(
// //               date.day.toString(),
// //               style: TextStyle(color: Colors.white),
// //             ),
// //           );
// //         },
// //       ),
// //       onDaySelected: (date, events) {
// //         setState(() {
// //           final List<Color> colors = _events![date] ?? [];
// //           if (colors.length >= 3) {
// //             colors.clear();
// //           }
// //           colors.add(Colors.green);
// //           colors.add(Colors.yellow);
// //           colors.add(Colors.teal);
// //           _events![date] = colors;
// //         });
// //       },
// //     );
// //   }
// // }

