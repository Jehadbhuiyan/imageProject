import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ItemTitle extends StatelessWidget {
  const ItemTitle({
    super.key, required this.ItemName, required this.color,
  });

  final String ItemName;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color:color,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1.w,
        ),
      ),
      // child: Row(
      //   children: [
      //     SizedBox(width: 8.w),
      //     Icon(Icons.double_arrow, color: Colors.blueAccent),
      //     SizedBox(width: 8.w),
      //     Text('পরিচিতি'),
      //   ],
      // ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                Container(
                  height: 32.h,
                  width: 32.w,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(
                      8.r,
                    ),
                  ),
                  child: Icon(
                    Icons.double_arrow,
                    color: Colors.blueAccent,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  ItemName,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
