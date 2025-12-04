// lib/screens/note_editor_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note;
  const NoteEditorScreen({super.key, this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController _titleC;
  late TextEditingController _contentC;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _titleC = TextEditingController(text: widget.note?.title ?? '');
    _contentC = TextEditingController(text: widget.note?.content ?? '');
  }

  @override
  void dispose() {
    _titleC.dispose();
    _contentC.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);

    final now = DateTime.now();
    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (widget.note == null) {
      final newNote = Note(
        title: _titleC.text.trim(),
        content: _contentC.text.trim(),
        createdAt: now,
        updatedAt: now,
      );
      await provider.addNote(newNote);
    } else {
      final updatedNote = Note(
        id: widget.note!.id,
        title: _titleC.text.trim(),
        content: _contentC.text.trim(),
        createdAt: widget.note!.createdAt,
        updatedAt: now,
      );
      await provider.updateNote(updatedNote);
    }

    setState(() => _saving = false);
    Navigator.of(context).pop(true); // trả về true để biết cần reload nếu cần
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Tạo ghi chú' : 'Chỉnh sửa ghi chú'),
        actions: [
          IconButton(
            icon: _saving
                ? CircularProgressIndicator(color: Colors.white)
                : Icon(Icons.save),
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: _titleC,
              decoration: InputDecoration(hintText: 'Tiêu đề'),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: TextField(
                controller: _contentC,
                decoration: InputDecoration(hintText: 'Nội dung'),
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
