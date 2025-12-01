
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:task_list/db_task/task_entity.dart';


class DBTask extends GetxService {
  late Database dbBase;

  Future<DBTask> init() async {
    await createTaskDB();
    return this;
  }

  createTaskDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'task.db');

    dbBase = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
          await createTaskTable(db);
          await createStopwatchTable(db);
        });
  }

  createTaskTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS task (id INTEGER PRIMARY KEY, createdTime TEXT, name TEXT, isDone INTEGER)');
  }

  createStopwatchTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS stopwatch (id INTEGER PRIMARY KEY, createdTime TEXT, recordTime TEXT)');
  }

  insertTask(TaskEntity entity) async {
    final id = await dbBase.insert('task', {
      'createdTime': entity.createdTime.toIso8601String(),
      'name': entity.name,
      'isDone': entity.isDone
    });
    return id;
  }

  updateTask(TaskEntity entity) async {
    await dbBase.update('task', {
      'isDone': entity.isDone
    }, where: 'id = ?', whereArgs: [entity.id]);
  }

  insertStopwatch(StopwatchEntity entity) async {
    final id = await dbBase.insert('stopwatch', {
      'createdTime': entity.createdTime.toIso8601String(),
      'recordTime': entity.recordTime
    });
    return id;
  }

  Future<List<TaskEntity>> getTaskAllData() async {
    var result = await dbBase.query('task', orderBy: 'createdTime DESC');
    return result.map((e) => TaskEntity.fromJson(e)).toList();
  }

  Future<List<StopwatchEntity>> getStopwatchAllData() async {
    var result = await dbBase.query('stopwatch', orderBy: 'createdTime ASC');
    return result.map((e) => StopwatchEntity.fromJson(e)).toList();
  }
}
