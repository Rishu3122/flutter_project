import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../models/note_model.dart';
import '../../../services/notes_service.dart';

class AddEditNoteViewModel extends BaseViewModel {
  final _notesService = locator<NotesService>();
  final _navigationService = locator<NavigationService>();
  final _snackbarService = locator<SnackbarService>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  NoteModel? _existingNote;
  bool get isEditMode => _existingNote != null;
  String get pageTitle => isEditMode ? 'Edit Note' : 'New Note';
  String get buttonText => isEditMode ? 'Update Note' : 'Save Note';

  void initialize(NoteModel? note) {
    _existingNote = note;
    if (note != null) {
      titleController.text = note.title;
      descriptionController.text = note.description;
    }
  }

  String? validateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a title';
    }
    if (value.trim().length < 3) {
      return 'Title must be at least 3 characters';
    }
    return null;
  }

  bool get canSave {
    return titleController.text.trim().isNotEmpty;
  }

 Future<void> saveNote() async {
  if (!formKey.currentState!.validate()) {
    return;
  }

  // Check if nothing changed in edit mode
  if (isEditMode) {
    if (_existingNote!.title == titleController.text.trim() &&
        _existingNote!.description == descriptionController.text.trim()) {
      // Just navigate back silently
      _navigationService.back();
      return;
    }
  }

  setBusy(true);

  try {
    final now = DateTime.now();
    
    if (isEditMode) {
      final updatedNote = _existingNote!.copyWith(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        updatedAt: now,
      );
      await _notesService.updateNote(updatedNote);
    } else {
      final newNote = NoteModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        createdAt: now,
        updatedAt: now,
      );
      await _notesService.addNote(newNote);
    }

    // Navigate back immediately after saving
    _navigationService.back(result: true);
  } catch (e) {
    // Only show error messages
    _snackbarService.showSnackbar(
      message: 'Error: ${e.toString()}',
      duration: const Duration(seconds: 3),
    );
  } finally {
    setBusy(false);
  }
}

  void onTitleChanged(String value) {
    notifyListeners();
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}