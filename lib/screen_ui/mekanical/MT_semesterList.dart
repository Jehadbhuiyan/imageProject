import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/eight.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/five.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/fourth.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/second.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/seven.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/six.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/therd.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt3.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_1.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_2.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_4.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_5.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_6.dart';
import 'package:jahedhasan003/screen_ui/mekanical/mt_7.dart';
import '../../../app/common/semester_name.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'mt_8.dart';

class Mecanical extends StatefulWidget {
  const Mecanical({super.key});

  @override
  State<Mecanical> createState() => _MecanicalState();
}

class _MecanicalState extends State<Mecanical> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Mecanical',),
      body: SingleChildScrollView(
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
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_1()));
                }, semister: '1st Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_2()));
                }, semister: '2nd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_3()));
                }, semister: '3rd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_4()));
                }, semister: '4th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_5()));
                }, semister: '5th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_6()));
                }, semister: '6th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_7()));
                }, semister: '7th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> mt_8()));
                }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

