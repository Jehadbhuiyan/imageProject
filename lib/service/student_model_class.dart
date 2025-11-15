class studentmodel {
  final int id;
  final String name;
  final int roll;
  final String address;
  final String group;

  studentmodel({
    required this.id,
    required this.name,
    required this.roll,
    required this.address,
    required this.group,
  });
  factory studentmodel.fromJson(Map<String, dynamic> jsondata) {
    return studentmodel(
      id: jsondata['id'] ?? 0,
      name: jsondata['name'] ?? '',
      roll: jsondata['roll'] ?? 0,
      address: jsondata['address'] ?? '',
      group: jsondata['group'] ?? '',
    );
  }
}

