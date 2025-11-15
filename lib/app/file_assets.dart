import 'package:flutter/cupertino.dart';
import '../screen_ui/arcitecur/arcithecsur.dart';
import '../screen_ui/blood_group/blood_donete.dart';
import '../screen_ui/computer/semester/semesterlist.dart';
import '../screen_ui/electrical/ET_semester_list.dart';
import '../screen_ui/hepline/helpline.dart';
import '../screen_ui/mekanical/MT_semesterList.dart';
import '../screen_ui/notice/notice.dart';
import '../screen_ui/porichiti/porichiti.dart';
import '../screen_ui/pryment/pryment_list.dart';
import '../screen_ui/result/resultsView.dart';
import '../screen_ui/rutine/rutine.dart';
import '../screen_ui/sivil/CT_semester_list.dart';
import '../screen_ui/teacherList/teacher_list.dart';
import '../screen_ui/textile/TT_semester_List.dart';


class AllItemList{

  static List<Widget> ItemPorichitiPage=[
    Porichiti(),
    TeacherListWithImage()
  ];
  static List<String> ItemPorichitiName=[
    'পরিচিতি',
    'শিক্ষক'
  ];
  static List<String> ItemPorichoyImage=[
    'assets/image/somporko.png',
    'assets/image/teacher.png',
  ];



  static List<String> ItemdepartmentImage=[
    'assets/image/computer.png',
    'assets/image/sivil.png',
    'assets/image/electrical.png',
    'assets/image/mekanic.png',
    'assets/image/textile.png',
    'assets/image/architecture.png',
  ];
  static List<String> ItemdepartmentName=[
    'কম্পিউটার',
    'সিভিল',
    'ইলেকট্রিক্যাল',
    'মেকানিক্যাল',
    'টেক্সটাইল',
    'আর্কিটেকচার',
  ];
  static List<Widget> ItemdepartmentPage=[
    Cst_SemesterList(),
    Sivil(),
    Electrical(),
    Mecanical(),
    Textile(),
    Architecher()
  ];

  static List<Widget> ItemNoticePage=[
    rutine(),
    Notice(),
    Resultsview()

  ];
  static List<String> ItemNoticeImage=[
    'assets/image/rutine.png',
    'assets/image/notice.png',
    'assets/image/result.jpg',
  ];
  static List<String> ItemNoticeName=[
    'রুটিন',
    'নোটিশ',
    'রেজাল্ট',
  ];



  static List<Widget> ItemhelpPage=[
    PrymentList(),
    BloodDonate(),
    SocialPage()
  ];
  static List<String> ItemhelpImage=[
  'assets/image/pryment.png',
    'assets/image/blood.png',
    'assets/image/helpline.png',
  ];
  static List<String> ItemhelpName=[
    'প্রেমেন্ট',
    'ইমেজ ব্লাড গ্রুপ',
    'হেল্প লাইন',
  ];

}