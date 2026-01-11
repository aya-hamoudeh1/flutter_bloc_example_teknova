import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/student_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/students/students_bloc.dart';
import '../blocs/students/students_event.dart';

class StudentCardWidget extends StatelessWidget {
  final Student student;

  const StudentCardWidget({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(student.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<StudentsBloc>().add(DeleteStudent(student.id));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${student.name} deleted'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                 // Note: Undo logic would require more complex state management/event
                 // For now, we keep it simple as requested.
              },
            ),
          ),
        );
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: CircleAvatar(
            backgroundColor: student.color.withAlpha(12),
            radius: 25,
            child: Text(
              student.name.substring(0, 1).toUpperCase(),
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: student.color,
                fontSize: 20,
              ),
            ),
          ),
          title: Text(
            student.name,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            "ID: ${student.idNumber}",
            style: GoogleFonts.poppins(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onPressed: () {
               // Navigate to details if needed
            },
          ),
        ),
      ),
    );
  }
}
