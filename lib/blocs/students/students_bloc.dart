import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'dart:math';

import '../../models/student_model.dart';
import 'students_event.dart';
import 'students_state.dart';

class StudentsBloc extends Bloc<StudentsEvent, StudentsState> {
  // Keeping a local list to simulate a repository/database
  List<Student> _students = [];
  final _uuid = const Uuid();
  final _random = Random();

  StudentsBloc() : super(StudentsInitial()) {
    on<LoadStudents>(_onLoadStudents);
    on<AddStudent>(_onAddStudent);
    on<DeleteStudent>(_onDeleteStudent);
  }

  void _onLoadStudents(LoadStudents event, Emitter<StudentsState> emit) {
    // REQ 1: Start with 3 dummy students
    _students = [
      Student(id: _uuid.v4(), name: "Alex Johnson", idNumber: "#10023", color: Colors.blueGrey),
      Student(id: _uuid.v4(), name: "Maria Garcia", idNumber: "#10045", color: Colors.teal),
      Student(id: _uuid.v4(), name: "Sam Smith", idNumber: "#10088", color: Colors.orangeAccent),
    ];
    emit(StudentsLoaded(List.from(_students)));
  }

  void _onAddStudent(AddStudent event, Emitter<StudentsState> emit) {
    final colors = [Colors.blue, Colors.redAccent, Colors.purple, Colors.green, Colors.indigo, Colors.teal, Colors.orange];

    final newStudent = Student(
      id: _uuid.v4(),
      name: event.name,
      idNumber: event.idNumber,
      color: colors[_random.nextInt(colors.length)],
    );

    // Add to top of list for visibility
    _students.insert(0, newStudent);
    emit(StudentsLoaded(List.from(_students)));
  }

  void _onDeleteStudent(DeleteStudent event, Emitter<StudentsState> emit) {
    _students.removeWhere((student) => student.id == event.studentId);
    
    if (_students.isEmpty) {
      emit(StudentsEmpty());
    } else {
      emit(StudentsLoaded(List.from(_students)));
    }
  }
}
