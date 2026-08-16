import 'package:flutter_bloc/flutter_bloc.dart';

import 'student_event.dart';
import 'student_state.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  StudentBloc() : super(const StudentState()) {
    on<AddTask>(_addTask);
    on<RemoveTask>(_removeTask);
    on<ResetTasks>(_resetTasks);
  }

  void _addTask(
    AddTask event,
    Emitter<StudentState> emit,
  ) {
    emit(
      state.copyWith(
        completedTasks: state.completedTasks + 1,
      ),
    );
  }

  void _removeTask(
    RemoveTask event,
    Emitter<StudentState> emit,
  ) {
    if (state.completedTasks <= 0) {
      return;
    }

    emit(
      state.copyWith(
        completedTasks: state.completedTasks - 1,
      ),
    );
  }

  void _resetTasks(
    ResetTasks event,
    Emitter<StudentState> emit,
  ) {
    emit(const StudentState(completedTasks: 0));
  }
}
