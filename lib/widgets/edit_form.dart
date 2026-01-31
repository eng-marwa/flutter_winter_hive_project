import 'package:flutter/material.dart';
import 'package:flutter_winter_hive_project/common_widgets/app_text_field.dart';
import 'package:flutter_winter_hive_project/model/note.dart';
import 'package:flutter_winter_hive_project/utils/date_time_manager.dart';
import 'package:flutter_winter_hive_project/utils/extensions/context_extension.dart';
import 'package:flutter_winter_hive_project/utils/validation_util.dart';
import 'package:hive/hive.dart';

class EditForm extends StatefulWidget {
  const EditForm({super.key, required this.note});

  final Note note;

  @override
  State<EditForm> createState() => _EditFormState();
}

class _EditFormState extends State<EditForm> {
  final GlobalKey<FormState> _editFormKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    _titleController.text = widget.note.title;
    _textController.text = widget.note.text;
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _editFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            hint: 'Note Title',
            controller: _titleController,
            validator: (value) => ValidationUtil.validateInput(value!),
          ),
          SizedBox(height: 10),
          AppTextField(
            hint: 'Note Text',
            controller: _textController,
            validator: (value) => ValidationUtil.validateInput(value!),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  if (_editFormKey.currentState!.validate()) {
                    int index = Hive.box<Note>(
                      'notes',
                    ).values.toList().indexOf(widget.note);
                    Note note = widget.note.copyWith(
                      title: _titleController.text,
                      text: _textController.text,
                      updatedDate: DateTimeManager.currentDateTime(),
                    );
                    _editNote(context, note, index);
                    Navigator.pop(context);
                  }
                },
                child: Text('Update'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _editNote(BuildContext context, Note note, int index) async {
    Box<Note> box = Hive.box('notes');
    await box.putAt(index, note);
    if (!context.mounted) return;
    // ignore: use_build_context_synchronously)
    context.showSnackBar('Note updated successfully');
  }
}
