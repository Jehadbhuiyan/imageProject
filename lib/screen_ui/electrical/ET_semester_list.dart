import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_1.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_2.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_3.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_4.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_5.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_6.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_7.dart';
import 'package:jahedhasan003/screen_ui/electrical/et_8.dart';
import '../../../app/common/semester_name.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class Electrical extends StatefulWidget {
  const Electrical({super.key});

  @override
  State<Electrical> createState() => _ElectricalState();
}

class _ElectricalState extends State<Electrical> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Electrical',),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_1()));
                }, semister: '1st Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_2()));
                }, semister: '2nd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_3()));
                }, semister: '3rd Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_4()));
                }, semister: '4th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_5()));
                }, semister: '5th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_6()));
                }, semister: '6th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_7()));
                }, semister: '7th Semester',),
                semesterNam(ontap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> et_8()));
                }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

