import 'package:firefly/resources/export_all.dart';

class PaymentTileWidget extends StatelessWidget {
  final String profileImg, status, detail, time, price, date;
  final Color color;
  // final String icon1, icon2, icon3;

  const PaymentTileWidget({
    Key? key,
    required this.profileImg,
    required this.time,
    required this.status,
    required this.detail,
    required this.price,
    required this.date,
    required this.color,
    // required this.icon1,
    // required this.icon2,
    // required this.icon3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 10.0,
      ),
      // decoration: BoxDecoration(
      //   // border: Border(
      //   //   bottom: BorderSide(width: 1.h, color: Color(0xffCFCFCF)),
      //   ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(2.0),
            decoration: BoxDecoration(
              border: Border.all(color: color),
              shape: BoxShape.circle,
              color: Colors.white,
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.grey.withOpacity(0.5),
              //     spreadRadius: 2,
              //     blurRadius: 5,
              //     offset: Offset(0, 3),
              //   ),
              // ],
            ),
            child: CircleAvatar(
              radius: 32.r,
              backgroundColor: Colors.transparent,
              // backgroundImage: AssetImage(
              //   profileImg,
              // ),
              child: ClipOval(
                child: Image.asset(
                  profileImg,
                ),
              ),
            ),
          ),
          SizedBox(width: 10), // Add space between profile image and text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 16.h,
                    color: Color(0xff00050B),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  detail,
                  style: TextStyle(
                    fontSize: 12.h,
                    color: Color(0XFF8B868A),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12.h,
                    color: Color(0XFF8B868A),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10), // Add space between text content and icons
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 16.h,
                  color: Color(0xff00050B),
                  fontWeight: FontWeight.w800,
                ),
              ),
              20.h.verticalSpace,
              Text(
                date,
                style: TextStyle(
                  fontSize: 10.h,
                  color: Color(0XFF8B868A),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
