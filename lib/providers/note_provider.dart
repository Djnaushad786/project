import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_model.dart';

class NoteProvider with ChangeNotifier {
  List<NoteModel> _notes = [];
  bool isDarkMode = false;

  List<NoteModel> get notes {
    List<NoteModel> pinned = _notes.where((n) => n.isPinned).toList();
    List<NoteModel> others = _notes.where((n) => !n.isPinned).toList();
    return [...pinned, ...others];
  }

  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final noteList = prefs.getStringList("notes") ?? [];
    _notes = noteList
        .map((e) => NoteModel.fromMap(jsonDecode(e)))
        .toList();
    isDarkMode = prefs.getBool("isDarkMode") ?? false;
    notifyListeners();
  }

  Future<void> addNote(NoteModel note) async {
    _notes.add(note);
    await saveNotes();
  }

  Future<void> updateNote(int index, NoteModel note) async {
    _notes[index] = note;
    await saveNotes();
  }

  Future<void> deleteNote(int index) async {
    _notes.removeAt(index);
    await saveNotes();
  }

  Future<void> togglePin(int index) async {
    _notes[index].isPinned = !_notes[index].isPinned;
    await saveNotes();
  }

  Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final noteList =
    _notes.map((note) => jsonEncode(note.toMap())).toList();
    await prefs.setStringList("notes", noteList);
    await prefs.setBool("isDarkMode", isDarkMode);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    isDarkMode = !isDarkMode;
    await saveNotes();
  }
}
