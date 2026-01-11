import 'package:equatable/equatable.dart';

sealed class StudentsEvent extends Equatable {
  const StudentsEvent();

  @override
  List<Object> get props => [];
}

class LoadStudents extends StudentsEvent {}

class AddStudent extends StudentsEvent {
  final String name;
  final String idNumber;

  const AddStudent({required this.name, required this.idNumber});

  @override
  List<Object> get props => [name, idNumber];
}

class DeleteStudent extends StudentsEvent {
  final String studentId;

  const DeleteStudent(this.studentId);

  @override
  List<Object> get props => [studentId];
}
