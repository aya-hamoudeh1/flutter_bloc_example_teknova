import 'package:equatable/equatable.dart';
import '../../models/student_model.dart';

sealed class StudentsState extends Equatable {
  const StudentsState();
  
  @override
  List<Object> get props => [];
}

final class StudentsInitial extends StudentsState {}

final class StudentsLoaded extends StudentsState {
  final List<Student> students;

  const StudentsLoaded(this.students);

  @override
  List<Object> get props => [students];
}

final class StudentsEmpty extends StudentsState {}
