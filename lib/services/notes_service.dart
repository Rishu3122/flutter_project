import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note_model.dart';

class NotesService with ChangeNotifier {
  static const String _boxName = 'notes_box';
  Box<NoteModel>? _notesBox;

  Future<void> init() async {
    try {
      await Hive.initFlutter();
      
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(NoteModelAdapter());
      }
      
      _notesBox = await Hive.openBox<NoteModel>(_boxName);
    } catch (e) {
      debugPrint('Error initializing Hive: $e');
      rethrow;
    }
  }

  List<NoteModel> getAllNotes() {
    if (_notesBox == null) return [];
    return _notesBox!.values.toList().reversed.toList();
  }

  Future<void> addNote(NoteModel note) async {
    if (_notesBox == null) return;
    await _notesBox!.put(note.id, note);
    notifyListeners();
  }

  Future<void> updateNote(NoteModel note) async {
    if (_notesBox == null) return;
    await _notesBox!.put(note.id, note);
    notifyListeners();
  }

  Future<void> deleteNote(String id) async {
    if (_notesBox == null) return;
    await _notesBox!.delete(id);
    notifyListeners();
  }

  NoteModel? getNoteById(String id) {
    if (_notesBox == null) return null;
    return _notesBox!.get(id);
  }

  Future<void> close() async {
    await _notesBox?.close();
  }
}