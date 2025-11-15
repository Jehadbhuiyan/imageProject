import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ItamGridView extends StatelessWidget {
  ItamGridView({
    super.key,
    required this.onItemTap,
    required this.itemImage,
    required this.itemname,
    required this.itemcount, required this.color,
  });

  final Function(int) onItemTap;
  final List<String> itemImage;
  final List<String> itemname;
  final int itemcount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(), // ⬅️ এটা দাও
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12.0.w,
          mainAxisSpacing: 12.0.w,
          childAspectRatio: 0.9,
        ),
        itemCount: itemcount,
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredGrid(
            position: index,
            columnCount: 3,
            duration: const Duration(milliseconds: 1200), // ⏳ slower animation
            child: SlideAnimation(
              verticalOffset: 80, //
              curve: Curves.easeOutExpo, // natural flow// smooth motion
              child: FadeInAnimation(
                duration: const Duration(milliseconds: 1400),
                delay: Duration(milliseconds: 250 * index), // ⏰ slower stagger
                curve: Curves.easeInOut,
                child: GestureDetector(
                  onTap: () => onItemTap(index),
                  child: Container(
                    height: 90.h,
                    width: 90.w,
                    decoration: BoxDecoration(
                      color:color,
                      borderRadius: BorderRadius.circular(16.r),
                      // border: Border.all(color: Colors.green, width: 1.w),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          spreadRadius: 2,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child:Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 60.h,
                              width: 60.w,
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              padding: EdgeInsets.all(8.w),
                              child: Image.asset(
                                itemImage[index],
                                fit: BoxFit.contain,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              itemname[index],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                        ],),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
