import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';

class carosol_slider extends StatefulWidget {
  const carosol_slider({super.key});

  @override
  State<carosol_slider> createState() => _carosol_sliderState();
}

class _carosol_sliderState extends State<carosol_slider> {
  final ValueNotifier<int> _CurectIndex = ValueNotifier(0);
  final supabase = Supabase.instance.client;

  List<String> imageUrls = [];

  // 🔹 Fetch Data From Supabase
  Future<void> getNoticeImage() async {
    try {
      final response = await supabase
          .from('slider')
          .select('img')
          .order('id', ascending: true);
      print("Slider Response: $response");

      if (response.isNotEmpty) {
        setState(() {
          imageUrls = response.map<String>((e) => e['img'] as String).toList();
        });
      }
    } catch (e) {
      print('Error loading slider images: $e');
    }
  }

  // 🔹 Realtime Update
  void realTimeupdate() {
    supabase.channel('public:slider')
        .onPostgresChanges(
      event: PostgresChangeEvent.all,
      schema: 'public',
      table: 'slider',
      callback: (payload) {
        getNoticeImage(); // Reload images automatically
      },
    )
        .subscribe();
  }

  @override
  void initState() {
    super.initState();
    getNoticeImage(); // Load initially
    realTimeupdate(); // Listen realtime changes
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double sliderHeight = MediaQuery.of(context).size.height * 0.30;

    return Column(
      children: [
        // 🔥 Loader while images are loading
        imageUrls.isEmpty
            ? SizedBox(
          height: sliderHeight,
          child: const Center(child: CircularProgressIndicator()),
        )
            : CarouselSlider(
          options: CarouselOptions(
            height: sliderHeight * 0.9,
            viewportFraction: 1,
            enlargeCenterPage: false,
            autoPlay: true,
            onPageChanged: (int index, _) {
              _CurectIndex.value = index;
            },
          ),
          items: imageUrls.map((image) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: screenWidth,
                  margin: EdgeInsets.symmetric(horizontal: 2.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blueAccent,
                  ),

                  // 🔥 CachedNetworkImage — Fast Load + Cache + Placeholder
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: image,
                      fit: BoxFit.cover,
                      width: screenWidth,
                      height: sliderHeight,
                      placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.error, size: 40),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),

        SizedBox(height: 10.h),

        // 🔥 Indicator Dots
        ValueListenableBuilder(
          valueListenable: _CurectIndex,
          builder: (context, index, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < imageUrls.length; i++)
                  Container(
                    height: 12.h,
                    width: 12.w,
                    margin: EdgeInsets.only(left: 4.r),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.grey.shade400, width: 1.5),
                      borderRadius: BorderRadius.circular(8.r),
                      color: index == i ? Colors.greenAccent : null,
                    ),
                  )
              ],
            );
          },
        )
      ],
    );
  }
}
