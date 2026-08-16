abstract class StudentEvent {
  const StudentEvent();
}

class AddTask extends StudentEvent {
  const AddTask();
}

class RemoveTask extends StudentEvent {
  const RemoveTask();
}

class ResetTasks extends StudentEvent {
  const ResetTasks();
}
