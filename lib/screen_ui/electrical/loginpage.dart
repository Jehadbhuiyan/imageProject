import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../auth/widget/Login_background.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {

  final TextEditingController _gmailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 130.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                'Welcome',
                style: TextStyle(fontSize: 40.sp, color: Colors.white),
              ),
            ),
            SizedBox(height: 140.h),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _globalKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),
                      SizedBox(height:10.h,),
                      TextFormField(
                        decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: Colors.grey.shade200
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
