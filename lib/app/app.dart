import 'package:flutter/material.dart';
import '../Home.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
              primaryColor: Color(0x1565C0),
              appBarTheme: AppBarTheme(
              ),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              hintStyle: const TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.grey
              ),
              fillColor: Colors.white,
              filled: true,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16
              ),
              enabledBorder: _getZeroBorder(),
              errorBorder: _getZeroBorder(),
            ),
          ),
          home: child,
        );
      },
      child: const Home(),
    );
  }
  OutlineInputBorder _getZeroBorder() {
    return const OutlineInputBorder(
      borderSide: BorderSide.none,
    );
  }
}


