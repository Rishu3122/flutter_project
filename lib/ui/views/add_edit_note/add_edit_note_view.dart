import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../../models/note_model.dart';
import 'add_edit_note_viewmodel.dart';

class AddEditNoteView extends StatelessWidget {
  final NoteModel? note;

  const AddEditNoteView({
    Key? key,
    this.note,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddEditNoteViewModel>.reactive(
      viewModelBuilder: () => AddEditNoteViewModel(),
      onViewModelReady: (model) => model.initialize(note),
      disposeViewModel: true,
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: Text(model.pageTitle),
          centerTitle: true,
          elevation: 0,
        ),
        body: model.isBusy
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: model.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: model.titleController,
                          decoration: InputDecoration(
                            labelText: 'Title *',
                            hintText: 'Enter note title',
                            prefixIcon: const Icon(Icons.title),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: model.validateTitle,
                          textCapitalization: TextCapitalization.sentences,
                          autofocus: !model.isEditMode,
                          maxLength: 100,
                          onChanged: model.onTitleChanged,
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: model.descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Description',
                            hintText: 'Enter note description',
                            prefixIcon: const Icon(Icons.description),
                            alignLabelWithHint: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          maxLines: 12,
                          minLines: 8,
                          textCapitalization: TextCapitalization.sentences,
                          maxLength: 5000,
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton.icon(
                          onPressed: model.canSave ? model.saveNote : null,
                          icon: const Icon(Icons.save),
                          label: Text(model.buttonText),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (model.isEditMode)
                          Text(
                            'Long press on a note in the list to delete it',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
