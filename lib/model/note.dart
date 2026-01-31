import 'package:hive/hive.dart';
part 'note.g.dart';
@HiveType(typeId: 1)
class Note {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String text;
  @HiveField(3)
  final String date;
  @HiveField(4)
  final String? color;
  @HiveField(5)
  final String? updatedDate;

  Note({
    this.id,
    required this.title,
    required this.text,
    required this.date,
    this.color,
    this.updatedDate,
  });

  Note copyWith({String? title, String? text, String? updatedDate}) {
    return Note(
      id: id,
      title: title ?? this.title,
      text: text ?? this.text,
      date: date,
      color: color,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }
  @override
  String toString(){
    return 'id: $id, title: $title, text: $text, date: $date, color: $color';
  }
}
