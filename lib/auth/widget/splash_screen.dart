 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jahedhasan003/auth/login.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../Home.dart';

class splashScreen extends StatefulWidget {
   const splashScreen({super.key});

   @override
   State<splashScreen> createState() => _splashScreenState();
 }

 class _splashScreenState extends State<splashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    // 🔥 Supabase এর current user check
    final user = Supabase.instance.client.auth.currentUser;

    if (user != null) {
      // ইউজার logged in → Home screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Home()),
      );
    } else {
      // ইউজার logged in নয় → Login Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      );
    }
  }


  @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: Center(
         child: Image.asset('assets/image/logo.png',width: 120.w,),
       )
     );
   }
 }
