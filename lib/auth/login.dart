import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jahedhasan003/Home.dart';
import 'package:jahedhasan003/auth/registation.dart';
import 'package:jahedhasan003/auth/widget/Login_background.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/SnackBar.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController gmail = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void clear() {
    gmail.clear();
    password.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loginBaground(
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 280.h),
                  TextFormField(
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
                    onPressed: () async {

                      if (_formKey.currentState!.validate()) {

                        try {
                          final response = await Supabase.instance.client.auth.signInWithPassword(
                            email: gmail.text,
                            password: password.text,
                          );

                          if (response.user != null) {
                            showCustomSnackBar(context, 'Login successfully!');
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => Home()),
                            );
                          }

                        } catch (e) {
                          showCustomSnackBar(context, e.toString());
                          print(e.toString());
                        }
                      }
                    },
                    child: Text('Login', style: TextStyle(fontSize: 20.sp)),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          TextButton(
                            onPressed: (){},
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(fontSize: 15.sp),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.w600,
                                fontSize: 15.sp,
                              ),
                              children: [
                                const TextSpan(text: "Don't have account? "),
                                TextSpan(
                                  text: 'Sign Up',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Registration(),
                                        ),
                                      );
                                    },
                                ),
                              ],
                            ),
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
  }@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    gmail.dispose();
    password.dispose();
  }

}
