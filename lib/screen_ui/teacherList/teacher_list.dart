import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../service/teacher_model_class.dart';
import '../../widgets/appbar_widget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TeacherListWithImage extends StatefulWidget {
  TeacherListWithImage({super.key});

  @override
  State<TeacherListWithImage> createState() => _TeacherListWithImageState();
}

class _TeacherListWithImageState extends State<TeacherListWithImage> {
  final SupabaseClient supabase = Supabase.instance.client;
  final List<Map<String, dynamic>> _list = [];
  List<Map<String, dynamic>> _allTeachers = [];
  List<Map<String, dynamic>> _filteredTeachers = [];

  String selectedDept = 'All';
  final List<String> departments = ['All', 'CST', 'ET', 'TT', 'CT', 'MT', 'Nontake'];

  void filterByDepartment(String dept) {
    setState(() {
      selectedDept = dept;
      if (dept == 'All') {
        _filteredTeachers = _allTeachers;
      } else {
        _filteredTeachers = _allTeachers
            .where((teacher) => teacher['dprt'].toString().toUpperCase() == dept.toUpperCase())
            .toList();
      }
    });
  }
  Future<void> getataSupabase() async {

    try {

      print("🟡 Fetching teacher data from Supabase...");

      final resporsce = await Supabase.instance.client
          .from('teachers')
          .select()
          .order('id', ascending: true);

      print("🟢 Supabase response: $resporsce");


      final List<Map<String, dynamic>> fetchedList = (resporsce as List)
          .map((e) {
        final data = TeacherModel.fromJson(e as Map<String, dynamic>);
        return {
          'name': data.name,
          'number': data.number,
          'dprt': data.dpmt,
          'group': data.group,
          'image': data.image,
          'id': data.id,
          'porichiti' : data.porichiti
        };
      })
          .toList();

      print("✅ Parsed List Length: ${fetchedList.length}");

      setState(() {
        _allTeachers = fetchedList;
        _filteredTeachers = fetchedList;

      });

    } catch (e,stack) {
      print("❌ Error fetching data: $e");
      print(stack);
    }

  }

  void realTimeupdate(){
    supabase.channel('public:teachers').onPostgresChanges(
        event: PostgresChangeEvent.all,
        schema: 'public',
        table: 'teachers',
        callback: (payload){
          getataSupabase();
        }
    ).subscribe();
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
      appBar: AppBarWidget(
        title: 'শিক্ষক পরিচিতি',
        actionsWidgets: [
          DropdownButton<String>(
            value: selectedDept,
            underline: const SizedBox(),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
            dropdownColor: Colors.blueGrey.shade50,
            items: departments.map((dept) {
              return DropdownMenuItem<String>(
                value: dept,
                child: Text(dept),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) filterByDepartment(value);
            },
          ),
          const SizedBox(width: 12),
        ],

      ),
      body: _filteredTeachers.isEmpty
          ? const Center(child: CircularProgressIndicator()): ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        itemCount: _filteredTeachers.length,
        itemBuilder: (context, index) {
          final list = _filteredTeachers[index];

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
                crossAxisAlignment: CrossAxisAlignment.center, // vertical center alignment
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
                          list['porichiti'],
                          style: TextStyle(
                            fontSize: 17.sp,
                            color: Colors.white70,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Department: ${list['dprt']}",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white70,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Number: ${list['number'].toString()}",
                          style: TextStyle(
                            fontSize: 16.sp,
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
                          'ইমেজ পলিটেকনিক ইনস্টিটিউট ,রংপুর।',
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
                  // ডান পাশে গোল image
                  CircleAvatar(
                    radius: 45.r, // image radius
                    backgroundImage: NetworkImage(list['image']),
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