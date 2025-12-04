// lib/widgets/note_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback? onTap;
  final Future<bool?> Function()? onDeleteConfirm; // optional confirm

  const NoteCard({
    super.key,
    required this.note,
    this.onTap,
    this.onDeleteConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final dateString = DateFormat('yyyy-MM-dd HH:mm').format(note.updatedAt);
    return Card(
      child: ListTile(
        title: Text(note.title.isEmpty ? '(No title)' : note.title),
        subtitle: Text(dateString, style: TextStyle(fontSize: 12)),
        onTap: onTap,
      ),
    );
  }
}
