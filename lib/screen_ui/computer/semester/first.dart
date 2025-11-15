import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../service/student_model_class.dart';
import '../../../widgets/appbar_widget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class cst_1 extends StatefulWidget {
  cst_1({super.key});

  @override
  State<cst_1> createState() => _cst_1State();
}

class _cst_1State extends State<cst_1> {
  bool isLoading = true;
  final SupabaseClient supabase = Supabase.instance.client;
  final List<Map<String, dynamic>> _list = [];

  Future<void> getataSupabase() async {
    try {
      setState(() {
        isLoading = true;
      });
      print("🟡 Fetching teacher data from Supabase...");

      final resporsce = await Supabase.instance.client
          .from('computer_1')
          .select()
          .order('id', ascending: true);

      print("🟢 Supabase response: $resporsce");

      final List<Map<String, dynamic>> fetchedList = (resporsce as List).map((
        e,
      ) {
        final data = studentmodel.fromJson(e as Map<String, dynamic>);
        return {
          'name': data.name,
          'roll': data.roll,
          'address': data.address,
          'group': data.group,
          'id': data.id,
        };
      }).toList();

      print("✅ Parsed List Length: ${fetchedList.length}");

      setState(() {
        _list.clear();
        _list.addAll(fetchedList);
        isLoading = false;
      });
    } catch (e, stack) {
      print("❌ Error fetching data: $e");
      print(stack);
    }
  }

  void realTimeupdate() {
    supabase
        .channel('public:computer_1')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'computer_1',
          callback: (payload) {
            getataSupabase();
          },
        )
        .subscribe();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getataSupabase();
    realTimeupdate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'তালিকা'),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
          ? const Center(child: Text('No data found 😔'))
          : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              itemCount: _list.length,
              itemBuilder: (context, index) {
                final list = _list[index];
                return Card(
                  elevation: 6,
                  shadowColor: Colors.teal.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      gradient: LinearGradient(
                        colors: [Colors.teal.shade400, Colors.teal.shade700],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center, // Row এর vertical alignment
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8.h),
                            Text(
                              list['name'],
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "Roll: ${list['roll'].toString()}",
                              style: TextStyle(
                                fontSize: 17.sp,
                                color: Colors.white70,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "Blood Group: ${list['group']}",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white70,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "Address : ${list['address']}",
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),
                      // এখানে গোল আকারে image
                      CircleAvatar(
                        radius: 30.r, // গোল circle এর আকার
                        backgroundImage: AssetImage('assets/image/student_id.png'),
                        backgroundColor: Colors.transparent,
                      ),
                    ],
                  ),
                  ),
                );
              },
            ),
    );
  }
}
