import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../widgets/appbar_widget.dart';

class rutine extends StatefulWidget {
  const rutine({super.key});

  @override
  State<rutine> createState() => _rutineState();
}


class _rutineState extends State<rutine> {
  final SupabaseClient supabase = Supabase.instance.client;
  List<String> imageUrls = [];
  Future<void> getNoticeImage() async {
    try {
      final response = await supabase
          .from('rutine')
          .select('img')
          .order('id', ascending: true);
      // .limit(1); // শুধু ১টা রেকর্ড আনবে

      if ((response as List).isNotEmpty) {
        setState(() {
          imageUrls = response.map<String>((e) => e['img'] as String).toList();
        });
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void realTimeupdate(){
    supabase.channel('public:rutine').onPostgresChanges(
        event: PostgresChangeEvent.all,
        schema: 'public',
        table: 'rutine',
        callback: (payload){
          getNoticeImage();
        }
    ).subscribe();
  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    realTimeupdate();
    getNoticeImage();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'tutine'),
      body: imageUrls.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: 16 / 9, // সবার জন্য একই অনুপাত
                child: Image.network(
                  imageUrls[index],
                  fit: BoxFit.cover, // ভরাট করবে কিন্তু crop না করে অনুপাত ঠিক রাখবে
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.error, color: Colors.red),
                ),
              ),
            ),
          );
        },
      ),

    );  }}
