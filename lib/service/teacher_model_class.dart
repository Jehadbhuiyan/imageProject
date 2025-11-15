class TeacherModel {
  final int id;
  final String name;
  final String dpmt;
  final int number;
  final String group;
  final String image;
  final String porichiti;


  TeacherModel({
    required this.id,
    required this.name,
    required this.dpmt,
    required this.number,
    required this.group,
    required this.image,
    required this.porichiti,


  });
  factory TeacherModel.fromJson(Map<String, dynamic> jsondata) {
    return TeacherModel(
      id: jsondata['id'] ?? 0,
      name: jsondata['name'] ?? '',
      dpmt: jsondata['dprt'] ?? '',
      number: jsondata['number'] ?? 0,
      group: jsondata['group'] ?? '',
      image: jsondata['image'] ?? '',
      porichiti: jsondata['podobi'] ?? '',


    );
  }
}
