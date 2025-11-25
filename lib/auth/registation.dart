import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jahedhasan003/auth/login.dart';
import 'package:jahedhasan003/auth/widget/Login_background.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/SnackBar.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  final TextEditingController name = TextEditingController();
  final TextEditingController gmail = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<bool> SignUp() async {
    try {
      final response = await Supabase.instance.client.auth.signUp(
        email: gmail.text,
        password: password.text,
        data: {'name': name.text},
      );

      if (response.user != null) {
        clear();
        return true; // success
      } else {
        showCustomSnackBar(context, 'Registration failed');
        return false; // failed
      }
    } catch (e) {
      showCustomSnackBar(context, e.toString());
      print('SignUp error: $e');
      return false; // exception
    }
  }
  void clear(){
    name.clear();
    gmail.clear();
    password.clear();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: registationBagraund(
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  SizedBox(height: 200.h),
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    controller: name,
                    decoration: InputDecoration(hintText: 'Name'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter your name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.emailAddress,
                    controller: gmail,
                    decoration: InputDecoration(hintText: 'Gmail'),
                    validator: (String? value) {
                      String email = value?.trim() ?? '';
                      if (EmailValidator.validate(email) == false) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    controller: password,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (String? value) {
                      if ((value?.isEmpty ?? true) || (value!.length < 6)) {
                        return 'Enter your password more than 6 letters';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: ()async{
                      if(_formKey.currentState!.validate()){
                        final Sucsess = await SignUp();
                        if(Sucsess){
                          showCustomSnackBar(context, 'Registration successfully!');
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Login(),
                            ),
                          );
                        }
                      };
                    },
                    child: Text(
                      'Registration',
                      style: TextStyle(fontSize: 20.sp),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                        ),
                        children: [
                          const TextSpan(text: "Already have an account? "),
                          TextSpan(
                            text: 'Sign In',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Login(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    gmail.dispose();
    password.dispose();
    name.clear();
  }
}
