class NoticeModel{
  final String img;

  NoticeModel({
    required this.img
});

  factory NoticeModel.fromJson(Map<String, dynamic> jsondata) {
    return NoticeModel(
      img: jsondata['image'] ?? '',
    );
  }
}
