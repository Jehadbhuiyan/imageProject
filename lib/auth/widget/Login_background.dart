import 'package:flutter/material.dart';
class loginBaground extends StatelessWidget {
  const loginBaground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/image/login.jpg',
            width: double.maxFinite,
            height: double.maxFinite,
            fit: BoxFit.cover,
        ),
        SafeArea(child: child),
      ],
    );
  }
}


class registationBagraund extends StatelessWidget {
  const registationBagraund({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/image/rajister.jpg',
          width: double.maxFinite,
          height: double.maxFinite,
          fit: BoxFit.cover,
        ),
        SafeArea(child: child),
      ],
    );
  }
}


