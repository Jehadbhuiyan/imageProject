import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_2.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_3.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_4.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_5.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_6.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_7.dart';
import 'package:jahedhasan003/screen_ui/arcitecur/at_8.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/eight.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/five.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/fourth.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/second.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/seven.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/six.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/therd.dart';
import '../../../app/common/semester_name.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'at_1.dart';

class Architecher extends StatefulWidget {
  const Architecher({super.key});

  @override
  State<Architecher> createState() => _ArchitecherState();
}

class _ArchitecherState extends State<Architecher> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'archi',),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_1()));
                }, semister: '1st Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_2()));
                }, semister: '2nd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_3()));
                }, semister: '3rd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_4()));
                }, semister: '4th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_5()));
                }, semister: '5th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_6()));
                }, semister: '6th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_7()));
                }, semister: '7th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> at_8()));
                }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

