import 'package:sqflite/sqflite.dart';

class TaskEntity {
  int id;
  DateTime createdTime;
  String name;
  int isDone;

  TaskEntity({required this.id, required this.createdTime, required this.name, required this.isDone});

  factory TaskEntity.fromJson(Map<String, dynamic> json) {
    return TaskEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      name: json['name'],
      isDone: json['isDone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'name': name,
      'isDone': isDone,
    };
  }

  bool get isDoneBool => isDone == 1;

}

class StopwatchEntity {
 int id;
 DateTime createdTime;
 String recordTime;

 StopwatchEntity({required this.id, required this.createdTime, required this.recordTime});

 factory StopwatchEntity.fromJson(Map<String, dynamic> json) {
   return StopwatchEntity(
     id: json['id'],
     createdTime: DateTime.parse(json['createdTime']),
     recordTime: json['recordTime'],
   );
 }

 Map<String, dynamic> toJson() {
   return {
     'id': id,
     'createdTime': createdTime.toIso8601String(),
     'recordTime': recordTime,
   };
 }
}