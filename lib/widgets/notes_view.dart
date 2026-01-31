import 'package:flutter/material.dart';
import 'package:flutter_winter_hive_project/model/note.dart';
import 'package:flutter_winter_hive_project/resources/app_colors.dart';
import 'package:flutter_winter_hive_project/utils/date_time_manager.dart';
import 'package:flutter_winter_hive_project/utils/extensions/context_extension.dart';
import 'package:flutter_winter_hive_project/widgets/edit_form.dart';
import 'package:flutter_winter_hive_project/widgets/empty_view.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<Note>>(
      valueListenable: Hive.box<Note>('notes').listenable(),
      builder: (context, notes, child) {
        return notes.isEmpty
            ? EmptyView()
            : ListView.separated(
                separatorBuilder: (context, index) => SizedBox(height: 5),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: notes.length,
                itemBuilder: (context, index) => Dismissible(
                  direction: DismissDirection.startToEnd,
                  onDismissed: (direction) =>
                      direction == DismissDirection.startToEnd
                      ? _deleteNote(index, notes, context)
                      : null,
                  background: Container(
                    decoration: BoxDecoration(
                      color: AppColors.redColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  key: UniqueKey(),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    tileColor: notes.getAt(index)!.color == null
                        ? AppColors.noteYellow
                        : Color(int.parse(notes.getAt(index)!.color!)),
                    onTap: () => _showEditDialog(context, notes.getAt(index)!),
                    leading: Container(
                      height: 10,
                      width: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.teal,
                      ),
                    ),
                    title: Text(notes.getAt(index)!.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(notes.getAt(index)!.text),
                        SizedBox(height: 4),
                        Text(
                          DateTimeManager.formatDateTime(
                            notes.getAt(index)!.date,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
      },
    );
  }

  void _showEditDialog(BuildContext context, Note note) {
    context.showAppDialog(
      title: 'Edit Note',
      content: EditForm(note: note),
    );
  }

  void _deleteNote(int index, Box<Note> notes, BuildContext context) {
    notes.deleteAt(index);
    context.showSnackBar('Note deleted successfully');
  }
}
