import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class carosol_slider extends StatefulWidget {
  const carosol_slider({super.key});

  @override
  State<carosol_slider> createState() => _carosol_sliderState();
}

class _carosol_sliderState extends State<carosol_slider> {
  final ValueNotifier<int> _CurectIndex = ValueNotifier(0);

  final  List<String> slderpic= [
    'assets/image/student1.png',
    'assets/image/student2.png',
    'assets/image/student3.png',
    'assets/image/student5.png',

  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double sliderHeight = MediaQuery.of(context).size.height * 0.3;

    return Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: sliderHeight*0.9,
              viewportFraction: 1,
              enlargeCenterPage: false,
              onPageChanged: (int curectIndex,_) {
                _CurectIndex.value = curectIndex;
              },
              autoPlay: true,
            ),
            items: slderpic.map((image) {
              return Builder(
                builder: (BuildContext context) {
                  return Container(
                    alignment: Alignment.center,
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.symmetric(horizontal: 2.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color:Colors.blueAccent,
                    ),
                    child:Image.asset(image,fit: BoxFit.cover,   width: screenWidth,
                      height: sliderHeight,),
                  );
                },
              );
            }).toList(),
          ),
           SizedBox(height: 10.h),
          ValueListenableBuilder(
              valueListenable: _CurectIndex,
              builder: (context, index, _) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i <slderpic.length; i++)
                      Container(
                        height: 12.h,
                        width: 12.w,
                        margin: EdgeInsets.only(left: 4.r),
                        decoration: BoxDecoration(
                            border: Border.all(color:Colors.grey.shade400,width: 1.5),
                            borderRadius: BorderRadius.circular(8.r),
                            color: index == i ? Colors.greenAccent : null
                        ),
                      )
                  ],
                );
              }
          )
        ]
    );
  }
}