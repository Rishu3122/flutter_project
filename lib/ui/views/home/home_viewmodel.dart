import 'package:notes_stacked/services/theme_service.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/note_model.dart';
import '../../../services/notes_service.dart';

class HomeViewModel extends BaseViewModel {
  final _notesService = locator<NotesService>();
  final _navigationService = locator<NavigationService>();
  final _dialogService = locator<DialogService>();
  final _snackbarService = locator<SnackbarService>();
  final _themeService = locator<ThemeService>();
  

  List<NoteModel> get notes => _notesService.getAllNotes();
  bool get hasNotes => notes.isNotEmpty;
  bool get isDarkMode => _themeService.isDarkMode.value;
  

  void initialize() {
    // Listen to notes service changes
    _notesService.addListener(_onNotesChanged);
  }

  void _onNotesChanged() {
    notifyListeners();
  }

  Future<void> navigateToAddNote() async {
    final result = await _navigationService.navigateToAddEditNoteView();
    if (result == true) {
      notifyListeners();
    }
  }

  Future<void> navigateToEditNote(NoteModel note) async {
    final result = await _navigationService.navigateToAddEditNoteView(
      note: note,
    );
    if (result == true) {
      notifyListeners();
    }
  }

  Future<void> deleteNote(NoteModel note) async {
    final response = await _dialogService.showConfirmationDialog(
      title: 'Delete Note',
      description: 'Are you sure you want to delete "${note.title}"?',
      confirmationTitle: 'Delete',
      cancelTitle: 'Cancel',
    );

    if (response?.confirmed == true) {
      await _notesService.deleteNote(note.id);
      _snackbarService.showSnackbar(
        message: 'Note deleted successfully',
        duration: const Duration(seconds: 2),
      );
    }
  }



Future<void> toggleTheme() async {
  await _themeService.toggleTheme();
  notifyListeners();
}

  Future<void> refresh() async {
    notifyListeners();
  }

  @override
  void dispose() {
    _notesService.removeListener(_onNotesChanged);
    super.dispose();
  }
}