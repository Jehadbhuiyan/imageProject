import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class semesterNam extends StatelessWidget {
  const semesterNam({
    super.key, required this.ontap, required this.semister,
  });

  final VoidCallback ontap;
  final String semister;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(8.r),
      child: Column(
        children: [
          Card(
            elevation: 10.w,
            color: Colors.green.shade400,            shadowColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: GestureDetector(
              onTap:ontap,
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      spreadRadius: 2,
                      offset: Offset(2, 3),
                    ),
                  ]
                ),
                height: 50.h,
                width: double.maxFinite,
                child: Center(
                  child:  Text(
                    semister,
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
