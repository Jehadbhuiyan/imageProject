import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:jahedhasan003/screen_ui/pryment/select_wellat.dart';
import '../../app/common/semester_name.dart';
import '../../widgets/appbar_widget.dart';

class PrymentList extends StatefulWidget {
  const PrymentList({super.key,});


  @override
  State<PrymentList> createState() => _PrymentListState();
}

class _PrymentListState extends State<PrymentList> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'Payment',),

      body:SingleChildScrollView(
        child: AnimationLimiter(
          child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 900),
              childAnimationBuilder: (widget) => SlideAnimation(
                horizontalOffset: 50.0,
                child: FadeInAnimation(
                  child: widget,
                ),
              ),
              children:[
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> SelectWellat('jeahd')));
                }, semister: '১। বেতন',),
                semesterNam(ontap: (){
              //    Navigator.push(context, MaterialPageRoute(builder: (context)=> SecondSemester()));
                }, semister: '২। ভর্তি ফি/ছাড়পত্র ফ্রি',),
                semesterNam(ontap: (){
               //   Navigator.push(context, MaterialPageRoute(builder: (context)=> therdSemesterStudent()));
                }, semister: '৩। বিলম্ব ফি',),
                semesterNam(ontap: (){
              //    Navigator.push(context, MaterialPageRoute(builder: (context)=> fourthSemesterStudent()));
                }, semister: '৪। সেমিস্টার ফি/উন্নয়ন ফি',),
                semesterNam(ontap: (){
              //    Navigator.push(context, MaterialPageRoute(builder: (context)=> fiveSemesterStudent()));
                }, semister: '৫। রেজিস্ট্রেশন ফি',),
                semesterNam(ontap: (){
              //    Navigator.push(context, MaterialPageRoute(builder: (context)=> sixSemesterStudent()));
                }, semister: '৬। ফরম ফিলাপ ফি',),
                semesterNam(ontap: (){
               //   Navigator.push(context, MaterialPageRoute(builder: (context)=> sevenSemesterStudent()));
                }, semister: '৭। ফিল্ড ট্রেনিং ফি',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '৮। আইডি কার্ড ফি',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '৯। লাইব্রেরী ফি ',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '১০। ভর্তি ফরম',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '১১। প্রশংসা পত্র ফি',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '১২। মধ্য পর্ব/টেস্ট পরীক্ষা ফি',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '১৩। নম্বর পত্র ফি ',),
                semesterNam(ontap: (){
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=> eightSemesterStudent()));
                }, semister: '১৪। বিবিধ',),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
