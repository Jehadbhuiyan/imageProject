import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/appbar_widget.dart';

class SocialPage extends StatelessWidget {
  const SocialPage({super.key});

  // ✅ Facebook খোলার ফাংশন
  Future<void> openFacebook() async {
    final Uri url = Uri.parse('https://facebook.com/groups/271694707211329/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  // ✅ Google খোলার ফাংশন
  Future<void> openGoogle() async {
    final Uri url = Uri.parse('https://image.edu.bd/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  // ✅ Gmail খোলার ফাংশন
  Future<void> openGmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: ' imagerelg@gmail.com', // এখানে প্রাপক Gmail দাও
      query: 'subject=Hello&body=How are you?', // Optional
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  // ✅ ফোন কল
  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }

  // ✅ SMS পাঠানো
  Future<void> sendMessage(String phoneNumber) async {
    final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber, queryParameters: {'body': 'Hello!'});
    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> actions = [
      {
        'title': 'Facebook',
        'icon': Icons.facebook,
        'color': Colors.blueAccent,
        'onTap': openFacebook,
      },
      {
        'title': 'Google',
        'icon': Icons.search,
        'color': Colors.redAccent,
        'onTap': openGoogle,
      },
      {
        'title': 'Gmail',
        'icon': Icons.mail,
        'color': Colors.orange,
        'onTap': openGmail,
      },
      {
        'title': 'Call',
        'icon': Icons.call,
        'color': Colors.green,
        'onTap': () => makePhoneCall('01704196114'),
      },
      {
        'title': 'Message',
        'icon': Icons.message,
        'color': Colors.teal,
        'onTap': () => sendMessage(' 01704196114'),
      },
    ];

    return Scaffold(
      appBar: AppBarWidget(title: 'হেল্প লাইন',),
      body: Container(
        padding: EdgeInsets.all(20.h),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurpleAccent, Colors.indigo],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final item = actions[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 6,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 25.r,
                  backgroundColor: item['color'],
                  child: Icon(item['icon'], color: Colors.white, size: 28.sp),
                ),
                title: Text(
                  item['title'],
                  style:  TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: item['onTap'],
              ),
            );
          },
        ),
      ),
    );
  }
}
