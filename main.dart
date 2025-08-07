import 'dart:html';

void main() {
  final InputElement? input = querySelector('#task-input') as InputElement?;
  final ButtonElement? addButton = querySelector('#add-button') as ButtonElement?;
  final UListElement? taskList = querySelector('#task-list') as UListElement?;
  final ParagraphElement? taskCounter = querySelector('#task-counter') as ParagraphElement?;

  final TaskManager manager = TaskManager(taskList!, taskCounter!);

  addButton?.onClick.listen((_) {
    final description = input?.value?.trim();
    if (description != null && description.isNotEmpty) {
      manager.addTask(description);
      input?.value = '';
    }
  });
}

class Task {
  final String description;
  bool completed;

  Task(this.description) : completed = false;
}

class TaskManager {
  final List<Task> _tasks = [];
  final UListElement taskListElement;
  final ParagraphElement counterElement;

  TaskManager(this.taskListElement, this.counterElement);

  void addTask(String description) {
    final task = Task(description);
    _tasks.add(task);
    _render();
  }

  void toggleTask(Task task, bool? value) {
    task.completed = value ?? false;
    _render();
  }

  void removeTask(Task task) {
    _tasks.remove(task);
    _render();
  }

  void _render() {
  taskListElement.children.clear();

  for (final task in _tasks) {
    final li = LIElement();

    // Declarar o checkbox primeiro
    final checkbox = CheckboxInputElement()
      ..checked = task.completed;

    // Adiciona o evento depois de declarar
    checkbox.onChange.listen((_) {
      toggleTask(task, checkbox.checked);
    });

    // Descrição da tarefa
    final span = SpanElement()
      ..text = task.description
      ..classes.add('task-desc');

    if (task.completed) {
      span.classes.add('completed');
    }

    // Botão para remover tarefa
    final removeBtn = ButtonElement()
  ..text = '✕'
  ..classes.add('remove-btn')
  ..onClick.listen((_) => removeTask(task));


    // Adiciona tudo no LI
    li.children.addAll([checkbox, span, removeBtn]);
    taskListElement.children.add(li);
  }

  final pendingCount = _tasks.where((t) => !t.completed).length;
  counterElement.text = '$pendingCount tarefa(s) pendente(s)';
}

}
