// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedNavigatorGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/material.dart' as _i4;
import 'package:flutter/material.dart';
import 'package:notes_stacked/models/note_model.dart' as _i5;
import 'package:notes_stacked/ui/views/add_edit_note/add_edit_note_view.dart'
    as _i3;
import 'package:notes_stacked/ui/views/home/home_view.dart' as _i2;
import 'package:stacked/stacked.dart' as _i1;
import 'package:stacked_services/stacked_services.dart' as _i6;

class Routes {
  static const homeView = '/';

  static const addEditNoteView = '/add-edit-note-view';

  static const all = <String>{
    homeView,
    addEditNoteView,
  };
}

class StackedRouter extends _i1.RouterBase {
  final _routes = <_i1.RouteDef>[
    _i1.RouteDef(
      Routes.homeView,
      page: _i2.HomeView,
    ),
    _i1.RouteDef(
      Routes.addEditNoteView,
      page: _i3.AddEditNoteView,
    ),
  ];

  final _pagesMap = <Type, _i1.StackedRouteFactory>{
    _i2.HomeView: (data) {
      return _i4.MaterialPageRoute<dynamic>(
        builder: (context) => const _i2.HomeView(),
        settings: data,
      );
    },
    _i3.AddEditNoteView: (data) {
      final args = data.getArgs<AddEditNoteViewArguments>(
        orElse: () => const AddEditNoteViewArguments(),
      );
      return _i4.MaterialPageRoute<dynamic>(
        builder: (context) =>
            _i3.AddEditNoteView(key: args.key, note: args.note),
        settings: data,
      );
    },
  };

  @override
  List<_i1.RouteDef> get routes => _routes;

  @override
  Map<Type, _i1.StackedRouteFactory> get pagesMap => _pagesMap;
}

class AddEditNoteViewArguments {
  const AddEditNoteViewArguments({
    this.key,
    this.note,
  });

  final _i4.Key? key;

  final _i5.NoteModel? note;

  @override
  String toString() {
    return '{"key": "$key", "note": "$note"}';
  }

  @override
  bool operator ==(covariant AddEditNoteViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.note == note;
  }

  @override
  int get hashCode {
    return key.hashCode ^ note.hashCode;
  }
}

extension NavigatorStateExtension on _i6.NavigationService {
  Future<dynamic> navigateToHomeView([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return navigateTo<dynamic>(Routes.homeView,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> navigateToAddEditNoteView({
    _i4.Key? key,
    _i5.NoteModel? note,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return navigateTo<dynamic>(Routes.addEditNoteView,
        arguments: AddEditNoteViewArguments(key: key, note: note),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithHomeView([
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  ]) async {
    return replaceWith<dynamic>(Routes.homeView,
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }

  Future<dynamic> replaceWithAddEditNoteView({
    _i4.Key? key,
    _i5.NoteModel? note,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transition,
  }) async {
    return replaceWith<dynamic>(Routes.addEditNoteView,
        arguments: AddEditNoteViewArguments(key: key, note: note),
        id: routerId,
        preventDuplicates: preventDuplicates,
        parameters: parameters,
        transition: transition);
  }
}
