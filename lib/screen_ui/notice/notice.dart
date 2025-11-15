import 'package:flutter/material.dart';
import 'package:jahedhasan003/screen_ui/notice/notice_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../widgets/appbar_widget.dart';

class Notice extends StatefulWidget {
  const Notice({super.key});

  @override
  State<Notice> createState() => _NoticeState();
}


class _NoticeState extends State<Notice> {
  final SupabaseClient supabase = Supabase.instance.client;
  String? imageUrl;

  Future<void> getNoticeImage() async {
    try {
      final response = await supabase
          .from('notice')
          .select('img')
          .order('id', ascending: true);
         // .limit(1); // শুধু ১টা রেকর্ড আনবে

      if ((response as List).isNotEmpty) {
        setState(() {
          imageUrl = response[0]['img'];
        });
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void realTimeupdate(){
    supabase.channel('public:notice').onPostgresChanges(
        event: PostgresChangeEvent.all,
        schema: 'public',
        table: 'notice',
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
      appBar: AppBarWidget(title: 'notice'),
      body: imageUrl == null
          ? Center(child: const CircularProgressIndicator())
          : Center(
        child: InteractiveViewer( // pinch zoom, pan support
          child: Image.network(
            imageUrl!,
            fit: BoxFit.contain, // পুরো image দেখাবে
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.error, color: Colors.red, size: 50),
          ),
        ),
      ),
    );    }}
