import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/appbar_widget.dart';
import 'Pryment_mathod.dart';

class SelectWellat extends StatefulWidget {
  const SelectWellat(data, {super.key});

  @override
  State<SelectWellat> createState() => _SelectWellatState();
}

class _SelectWellatState extends State<SelectWellat> {
  bool isSucess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBarWidget(title: 'Payment',),
      body: Center(
        child: isSucess
            ? CircularProgressIndicator()
            : InkWell(
          onTap: () async {
            setState(() {
              isSucess = true;
            });

            await bkashPryment(context);

            setState(() {
              isSucess = false;
            });
          },
          child: CircleAvatar(
            radius: 40.r, // ছবির আকার
            backgroundImage: AssetImage('assets/image/bkash.png'),
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
