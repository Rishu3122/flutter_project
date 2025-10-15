import 'package:notes_stacked/services/theme_service.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import '../services/notes_service.dart';
import '../ui/views/home/home_view.dart';
import '../ui/views/add_edit_note/add_edit_note_view.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView, initial: true),
    MaterialRoute(page: AddEditNoteView),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: NotesService),
    LazySingleton(classType: ThemeService),
  ],
)
class App {}