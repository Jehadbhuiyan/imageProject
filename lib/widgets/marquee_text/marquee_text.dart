import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class marquee_text extends StatelessWidget {
  const marquee_text({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Marquee(
        text: '  আসসালামু আলাইকুম ইমেজ পলিটেকনিক ইনস্টিটিউট এর পক্ষ থেকে সবাইকে স্বাগতম।',
        style: TextStyle(fontSize: 22,color: Colors.white),
        scrollAxis: Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.start,
        blankSpace: 20.0,
        velocity: 100.0,
        pauseAfterRound: Duration(seconds: 1),
        startPadding: 10.0,
        accelerationDuration: Duration(seconds: 1),
        accelerationCurve: Curves.linear,
        decelerationDuration: Duration(milliseconds: 500),
        decelerationCurve: Curves.easeOut,
      ),
    );
  }
}
