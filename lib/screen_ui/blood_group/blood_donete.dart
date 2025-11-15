import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../service/blood_donate_model.dart';
import '../../widgets/SnackBar.dart';
import '../../widgets/appbar_widget.dart';

class BloodDonate extends StatefulWidget {
  const BloodDonate({super.key});

  @override
  State<BloodDonate> createState() => _BloodDonateState();
}

class _BloodDonateState extends State<BloodDonate> {
  final SupabaseClient supabase = Supabase.instance.client;
  final List<Map<String, dynamic>> _list = [];
   List<String> bloodGroup = ['A+','A−','B+','B−','AB+','AB−','O+','O−'];
  List<String> DepartmentList = ['CST','ET','MT','CT','AT','TT'];
  DateTime? dateTime;


  Future<void> selectdate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        dateTime = pickedDate;
        lastDateController.text =
        "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
      });
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getataSupabase();
    realTimeupdate();
  }


  Future<void> getataSupabase() async {
    try {
      final response = await Supabase.instance.client
          .from('blooddonetlist')
          .select()
          .order('id', ascending: true);

      final List<Map<String, dynamic>> fetchedList = (response as List)
          .map((e) {
        final data = BloodMode.fromJson(e as Map<String, dynamic>);
        return {
          'name': data.name,
          'number': data.number,
          'dprt': data.department,
          'group': data.group,
          'last': data.lastdate,
          'id': data.id,
        };
      })
          .toList();

      setState(() {
        _list.clear();
        _list.addAll(fetchedList);
      });

      print("Fetched ${_list.length} items from Supabase");
    } catch (e) {
      print("Error fetching Supabase data: $e");
    }
  }
  void realTimeupdate(){
    supabase.channel('public:blooddonetlist').onPostgresChanges(
        event: PostgresChangeEvent.all,
        schema: 'public',
        table: 'blooddonetlist',
        callback: (payload){
          getataSupabase();
        }
    ).subscribe();
  }



  Future<void> sendDataSupabase() async {
    final bloodData = BloodMode(
      id: Random().nextInt(100),
      name: nameController.text,
      department: departmentController.text,
      number: int.parse(numberController.text),
      group: groupController.text,
      lastdate: lastDateController.text,
    );
    print('🩸 Sending to Supabase: ${bloodData.toJson()}');
    final response = await Supabase.instance.client
        .from('blooddonetlist')
        .insert(bloodData.toJson());

    showCustomSnackBar(context, 'Data saved to Supabase successfully!');
    print('✅ Supabase Response: $response');
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController groupController = TextEditingController();
  final TextEditingController lastDateController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  void showAlartdialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            'apner infomation add krun',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min, // compact height
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    keyboardType: TextInputType.text,
                    controller: nameController,
                    decoration: InputDecoration(hintText: 'Name'),
                    validator: (value) => value!.isEmpty ? 'Enter Name' : null,
                  ),
                  SizedBox(height: 8.h),
                  DropdownButtonFormField<String>(
                    value: departmentController.text.isNotEmpty ? departmentController.text : null,
                    items: DepartmentList.map((group) {
                      return DropdownMenuItem<String>(
                        value: group,
                        child: Text(group),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        departmentController.text = value!;
                      });
                    },
                    decoration: const InputDecoration(hintText: 'Select Department'),
                    validator: (value) => value == null || value.isEmpty ? 'Select a Department' : null,
                  ),// department list
                  SizedBox(height: 8.h),
                  TextFormField(
                    controller: numberController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(hintText: 'Number'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter Number' : null,
                  ),
                  SizedBox(height: 8.h),
                  DropdownButtonFormField<String>(
                    value: groupController.text.isNotEmpty ? groupController.text : null,
                    items: bloodGroup.map((group) {
                      return DropdownMenuItem<String>(
                        value: group,
                        child: Text(group),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        groupController.text = value!;
                      });
                    },
                    decoration: const InputDecoration(hintText: 'Select Blood Group'),
                    validator: (value) => value == null || value.isEmpty ? 'Select a group' : null,
                  ), // group lost
                  SizedBox(height: 8.h),
                  TextFormField(
                    controller: lastDateController,
                    readOnly: true,
                    onTap: selectdate, // ক্লিক করলে DatePicker ওপেন হবে
                    decoration: const InputDecoration(
                      hintText: 'Select Last Date',
                      suffixIcon: Icon(Icons.calendar_month),
                    ),
                    validator: (value) => value!.isEmpty ? 'Select a Date' : null,
                  ),
                ],
              ),
            ),
          ),
          actionsPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text('Cancel', style: TextStyle(color: Colors.black)),
            ),
            TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  sendDataSupabase();
                  Navigator.pop(context);
                  showCustomSnackBar(context, 'Data saved successfully!');
                }
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }


  @override

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAlartdialog();
        },
        elevation: 10,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      appBar:AppBarWidget(title: 'Blood Bank',),
      body: ListView.builder(
        padding: EdgeInsets.all(12.w),
        itemCount: _list.length,
        itemBuilder: (_, index) {
         final list = _list[index];
          return Padding(
            padding: EdgeInsets.all(8.w),
            child: Card(
              elevation: 6,
              margin: EdgeInsets.symmetric(vertical: 8.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    gradient: LinearGradient(
                      colors: [Colors.green.shade400, Colors.green.shade700],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            list['name'],
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                             child: Text(
                               list['group'], style: TextStyle(
                                 fontSize: 16.sp,
                                 fontWeight: FontWeight.bold,
                                 color: Colors.white,
                               ),
                             ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Divider(color: Colors.white24, thickness: 1),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              "Department: ${list['dprt']}",
                              style: TextStyle(
                                fontSize: 17.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Text('  Last Date :',style: TextStyle(fontSize:17,                                color: Colors.white,),),
                     //    Icon(Icons.call, color: Colors.white70, size: 20.sp),
                          SizedBox(width: 8.w),
                          Text(list['last'].toString(),
                            style: TextStyle(
                              fontSize: 17.sp,
                              color: Colors.white,
                            ),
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
      ),
    );
  }

}
