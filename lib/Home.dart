import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app/file_assets.dart';
import 'widgets/appbar_widget.dart';
import 'widgets/carouser_slider.dart';
import 'widgets/itemTitle.dart';
import 'widgets/item_gridview.dart';
import 'widgets/marquee_text/marquee_text_notice_bar.dart';
import 'screen_ui/computer/semester/semesterlist.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  Future<bool> _showExitDialog(BuildContext context) async {
    final result = await showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      pageBuilder: (context, _, __) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.8, end: 1.0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              builder: (context, scale, child) {
                return Transform.scale(scale: scale, child: child);
              },
              child: Container(
                width: 280.w,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B263B),
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.exit_to_app,
                        color: Colors.redAccent, size: 50),
                    SizedBox(height: 12.h),
                    const Text(
                      "অ্যাপ থেকে বের হতে চান?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8.h),
                    const Text(
                      "আপনি কি সত্যিই অ্যাপটি বন্ধ করতে চান?",
                      textAlign: TextAlign.center,
                      style:
                      TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text("হ্যাঁ",
                              style: TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            Colors.greenAccent.shade400,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () =>
                              Navigator.of(context).pop(false),
                          child: const Text("না",
                              style: TextStyle(color: Colors.black)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    return result ?? false;
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool shouldExit = await _showExitDialog(context);
        if (shouldExit) {
          return true; // অ্যাপ বন্ধ করবে
        } else {
          // ডায়ালগ বন্ধের পর আবারও ব্যাক প্রেস ধরবে
          return Future.value(false);
        }      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),

        // ✅ Drawer
        drawer: Drawer(
          backgroundColor: const Color(0xFF1B263B),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: Color(0xFF415A77),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage('assets/image/logo.png'),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Image Polytechnic',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'imagepolytechnic.edu.bd',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home, color: Colors.white),
                title: const Text('হোম', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.school, color: Colors.white),
                title: const Text('ডিপার্টমেন্ট', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cst_SemesterList()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.notifications, color: Colors.white),
                title: const Text('নোটিশ বোর্ড', style: TextStyle(color: Colors.white)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.call, color: Colors.white),
                title: const Text('কল করুন', style: TextStyle(color: Colors.white)),
                onTap: (){},
              ),
              const Divider(color: Colors.white54),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.white),
                title: const Text('অ্যাপ সম্পর্কে', style: TextStyle(color: Colors.white)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text('লগআউট', style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),

        appBar: AppBarWidget(
          title: 'Image Polytechnic',
          image: 'assets/image/logo.png',
        ),

        body: Column(
          children: [
            SizedBox(height: 5.h),
            Marquee_text_notice_bar(),
            SizedBox(height: 2.h),
            carosol_slider(),
            SizedBox(height: 12.h),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ItemTitle(color: const Color(0xFF00FFB9), ItemName: 'পরিচিতি'),
                      SizedBox(height: 8.h),
                      ItamGridView(
                        color: const Color(0xFF00FFB9),
                        onItemTap: (index) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              AllItemList.ItemPorichitiPage[index],
                            ),
                          );
                        },
                        itemImage: AllItemList.ItemPorichoyImage,
                        itemname: AllItemList.ItemPorichitiName,
                        itemcount: AllItemList.ItemPorichoyImage.length,
                      ),
                      SizedBox(height: 24.h),
                      ItemTitle(
                        color: Colors.lightBlueAccent.shade200,
                        ItemName: 'ডিপার্টমেন্ট সমূহ ঃ',
                      ),
                      SizedBox(height: 8.h),
                      ItamGridView(
                        color: Colors.lightBlueAccent.shade200,
                        onItemTap: (index) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              AllItemList.ItemdepartmentPage[index],
                            ),
                          );
                        },
                        itemImage: AllItemList.ItemdepartmentImage,
                        itemname: AllItemList.ItemdepartmentName,
                        itemcount: AllItemList.ItemdepartmentImage.length,
                      ),
                      SizedBox(height: 24.h),
                      ItemTitle(
                        color: Colors.orangeAccent.shade200,
                        ItemName: 'নোটিশ',
                      ),
                      SizedBox(height: 8.h),
                      ItamGridView(
                        color: Colors.orangeAccent.shade200,
                        onItemTap: (index) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              AllItemList.ItemNoticePage[index],
                            ),
                          );
                        },
                        itemImage: AllItemList.ItemNoticeImage,
                        itemname: AllItemList.ItemNoticeName,
                        itemcount: AllItemList.ItemNoticeImage.length,
                      ),
                      SizedBox(height: 24.h),
                      ItemTitle(color: const Color(0xFFFF6F91), ItemName: 'হেল্প'),
                      SizedBox(height: 8.h),
                      ItamGridView(
                        color: const Color(0xFFFF6F91),
                        onItemTap: (index) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              AllItemList.ItemhelpPage[index],
                            ),
                          );
                        },
                        itemImage: AllItemList.ItemhelpImage,
                        itemname: AllItemList.ItemhelpName,
                        itemcount: AllItemList.ItemhelpImage.length,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  }

