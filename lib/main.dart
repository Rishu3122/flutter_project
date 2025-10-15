import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notes_stacked/services/theme_service.dart';
import 'package:stacked_services/stacked_services.dart';
import 'app/app.locator.dart';
import 'app/app.router.dart';
import 'services/notes_service.dart';

// ADD THIS LINE
late ThemeService _themeService;

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
    );
    
    setupLocator();
    
    final notesService = locator<NotesService>();
    await notesService.init();

    // CHANGE THIS LINE FROM:
    // final themeService = locator<ThemeService>();
    // TO:
    _themeService = locator<ThemeService>();
    await _themeService.init();  
    
    runApp(const MyApp());
  } catch (e) {
    print('Error in main: $e');
    runApp(const ErrorApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // CHANGE THIS LINE FROM:
    // final themeService = locator<ThemeService>();
    // TO: (just remove this line completely since we use _themeService now)
    
    return ValueListenableBuilder<bool>(
      valueListenable: _themeService.isDarkMode,
      builder: (context, isDark, child) {
        return MaterialApp(
          title: 'Notes App',
          debugShowCheckedModeBanner: false,
          themeMode: _themeService.themeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            cardTheme: CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              elevation: 0,
            ),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            cardTheme: CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              elevation: 0,
            ),
          ),
          navigatorKey: StackedService.navigatorKey,
          onGenerateRoute: StackedRouter().onGenerateRoute,
          initialRoute: Routes.homeView,
        );
      },
    );
  }
}

class ErrorApp extends StatelessWidget {
  const ErrorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(Icons.error_outline, size: 48, color: Colors.red),
               SizedBox(height: 16),
               Text(
                'Failed to initialize app',
                style: TextStyle(fontSize: 18),
              ),
               SizedBox(height: 8),
               Text(
                'Please restart the app',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
