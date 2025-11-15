import 'package:flutter/material.dart';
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
import 'first.dart';

class Cst_SemesterList extends StatefulWidget {
  const Cst_SemesterList({super.key});

  @override
  State<Cst_SemesterList> createState() => _Cst_SemesterListState();
}

class _Cst_SemesterListState extends State<Cst_SemesterList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Computer',),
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
                       Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_1()));
                    }, semister: '1st Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> tt_2()));
                    }, semister: '2nd Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_3()));
                    }, semister: '3rd Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_4()));
                    }, semister: '4th Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_5()));
                    }, semister: '5th Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_6()));
                    }, semister: '6th Semester',),
                    semesterNam(ontap: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_7()));
                    }, semister: '7th Semester',),
                    semesterNam(ontap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> cst_8()));
                      }, semister: '8th Semester',),
              ],
            ),
          ),
        ),
      ),

    );
  }
}

