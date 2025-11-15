import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/eight.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/five.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/fourth.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/second.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/seven.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/six.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/therd.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_1.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_2.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_3.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_4.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_5.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_6.dart';
import 'package:jahedhasan003/screen_ui/sivil/ct_7.dart';
import '../../../app/common/semester_name.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'ct_8.dart';

class Sivil extends StatefulWidget {
  const Sivil({super.key});

  @override
  State<Sivil> createState() => _SivilState();
}

class _SivilState extends State<Sivil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Civil',),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_1()));
                }, semister: '1st Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_2()));
                }, semister: '2nd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_3()));
                }, semister: '3rd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_4()));
                }, semister: '4th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_5()));
                }, semister: '5th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_6()));
                }, semister: '6th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_7()));
                }, semister: '7th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ct_8()));
                }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

