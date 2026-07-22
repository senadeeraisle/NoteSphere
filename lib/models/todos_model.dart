import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
part 'todos_model.g.dart';

@HiveType(typeId: 2)
class ToDos {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final DateTime date;
  @HiveField(4)
  final DateTime time;
  @HiveField(5)
  final bool isDone;

  ToDos({
    String? id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.isDone,
  }) : id = id ?? const Uuid().v4();
}
