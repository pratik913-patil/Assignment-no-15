import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/student_bloc.dart';
import 'screens/student_dashboard.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StudentBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Student Dashboard',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF6750A4),
        ),
        home: const StudentDashboard(),
      ),
    );
  }
}
