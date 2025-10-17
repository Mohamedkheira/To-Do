class Task{
  String? id;
  String? title;
  String? description;
  int? date;
  int? time;
  bool? isDone;
  Task({
   this.id,
   this.title,
   this.description,
   this.date,
   this.time,
   this.isDone = false,
});

  Task.fromFirestore(Map<String,dynamic>? data):this(
    id: data?['id'],
    title: data?['title'],
    description: data?['description'],
    time: data?['time'],
    date: data?['date'],
    isDone: data?['isDone']
  );

  Map<String,dynamic> toFirestore(){
    return {
      'id':id,
      'title': title,
      'description' : description,
      'time' : time,
      'date' : date,
      'isDone' : isDone,
    };
  }

}