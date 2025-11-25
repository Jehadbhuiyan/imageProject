import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../auth/widget/splash_screen.dart';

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
                  color: Colors.black54
              ),
              helperStyle: const TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.black
              ),

              fillColor: Colors.grey.shade200,
              filled: true,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w
              ),
              enabledBorder: _getZeroBorder(),
              errorBorder: _getZeroBorder(),
            ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                    fixedSize: const Size.fromWidth(double.maxFinite),
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r)
                    )
                ),
              )          ),
          home: child,
        );
      },
      child: const splashScreen(),
    );
  }
  OutlineInputBorder _getZeroBorder() {
    return const OutlineInputBorder(
      borderSide: BorderSide.none,
    );
  }
}


