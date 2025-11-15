class BloodModel {
  final String name;
  final String department;
  final String number;
  final String group;
  final String lastDate;

  BloodModel({
    required this.name,
    required this.department,
    required this.number,
    required this.group,
    required this.lastDate,

  });
  factory BloodModel.fromJson(String docId,Map<String, dynamic> jsondata) {
    return BloodModel(
      name: jsondata['name'] ?? '',
      department: jsondata['department'] ?? '',
      number: jsondata['number'] ?? '',
      group: jsondata['group'] ?? '',
      lastDate: jsondata['lastDate'] ?? '',

    );
  }
}


class BloodMode {
  final String name;
  final String department;
  final int number;
  final String group;
  final String lastdate;
  final int id;
  BloodMode({
    required this.name,
    required this.department,
    required this.number,
    required this.group,
    required this.lastdate,
    required this.id,


  });
  factory BloodMode.fromJson(Map<String, dynamic> jsonData) {
    return BloodMode(
      name: jsonData['name'] ?? '',
      department: jsonData['department'] ?? '',
      number: jsonData['number'] ?? 0,
      group: jsonData['group'] ?? '',
      lastdate: jsonData['last_date'] ?? 0,
      id:jsonData['id'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'department': department,
      'number': number,
      'group': group,
      'last_date': lastdate,
    };
  }
}

