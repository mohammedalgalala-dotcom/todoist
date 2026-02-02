class TaskModel {
  int? id;
  int userId;
  String title;
  String date;
  String category;
  bool isDone;

  TaskModel({
    this.id,
    required this.userId,
    required this.title,
    required this.date,
    required this.category,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'date': date,
      'category_name': category,
      'isDone': isDone ? 1 : 0,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      userId: map['user_id'],
      title: map['title'],
      date: map['date'],
      category: map['category_name'],
      isDone: map['isDone'] == 1,
    );
  }
}
