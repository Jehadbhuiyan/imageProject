import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/computer/semester/second.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_1.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_3.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_4.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_5.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_6.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_7.dart';
import 'package:jahedhasan003/screen_ui/textile/tt_8.dart';
import '../../../app/common/semester_name.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class Textile extends StatefulWidget {
  const Textile({super.key});

  @override
  State<Textile> createState() => _TextileState();
}

class _TextileState extends State<Textile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Textile',),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_1()));
                }, semister: '1st Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_2()));
                }, semister: '2nd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_3()));
                }, semister: '3rd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_4()));
                }, semister: '4th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_5()));
                }, semister: '5th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_6()));
                }, semister: '6th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_7()));
                }, semister: '7th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_8()));
                }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

