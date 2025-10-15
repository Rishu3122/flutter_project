import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'home_viewmodel.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      onViewModelReady: (model) => model.initialize(),
      disposeViewModel: true,
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          
          title: Text(
            'My Notes',
            style: GoogleFonts.pacifico(
            fontSize: 22,
          ),
            
            ),
          
          centerTitle: true,
          elevation: 0,
          actions: [
          IconButton(
            icon: Icon(
              model.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: model.toggleTheme,
            tooltip: model.isDarkMode ? 'Light Mode' : 'Dark Mode',
          ),
          
        ],
          
        ),
        body: !model.hasNotes
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.note_add_outlined,
                      size: 100,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No notes yet',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap the + button to create your first note',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
              
            : RefreshIndicator(
                onRefresh: model.refresh,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  itemCount: model.notes.length,
                  itemBuilder: (context, index) {
                    final note = model.notes[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 6,
                      ),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: InkWell(
                        onTap: () => model.navigateToEditNote(note),
                        onLongPress: () => model.deleteNote(note),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      note.title,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                              if (note.description.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  note.description,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                    height: 1.4,
                                  ),
                                ),
                              ],
                              
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: model.navigateToAddNote,
          icon: const Icon(Icons.add),
          label: const Text('New Note'),
        ),
      ),
    );
  }

 
}