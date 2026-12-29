import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_with_getx/app/data/models/task.dart';
import 'package:todo_list_with_getx/app/data/providers/task/provider.dart';
import 'package:todo_list_with_getx/app/data/services/storage/repository.dart';
import 'package:todo_list_with_getx/app/modules/home/controller.dart';

class MemoryRepository implements TaskRepository {
  List<Task> saved = [];

  @override
  late TaskProvider taskProvider;

  @override
  List<Task> readTasks() => saved;

  @override
  void writeTasks(List<Task> tasks) => saved = List.of(tasks);
}

void main() {
  const work = Task(title: 'Work', icon: 1, color: '#FF0000');
  late HomeController controller;

  setUp(() => controller = HomeController(taskRepository: MemoryRepository()));

  test('the same task is added only once', () {
    expect(controller.addTask(work), isTrue);
    expect(controller.addTask(work), isFalse);
    expect(controller.tasks.length, 1);
  });

  test('a new task is empty', () {
    expect(controller.isTodoEmpty(work), isTrue);
  });

  test('todos are added, finished and counted', () {
    controller.addTask(work);
    expect(controller.updateTask(controller.tasks.first, 'write report'), isTrue);
    expect(controller.updateTask(controller.tasks.first, 'write report'), isFalse);
    controller.updateTask(controller.tasks.first, 'send mail');

    controller.changeTask(controller.tasks.first);
    controller.changeTodos(controller.tasks.first.todos!);
    controller.doneTodo('send mail');
    controller.updateTodos();

    expect(controller.getTotalTask(), 2);
    expect(controller.getTotalDoneTask(), 1);
    expect(controller.getDoneTodo(controller.tasks.first), 1);
  });

  test('deleting a finished todo', () {
    controller.changeTodos([
      {'title': 'a', 'done': true},
      {'title': 'b', 'done': false},
    ]);
    controller.deleteDoneTodo({'title': 'a', 'done': true});
    expect(controller.doneTodos, isEmpty);
    expect(controller.doingTodos.length, 1);
  });

  test('a task survives json', () {
    const task = Task(title: 'Home', icon: 2, color: '#00FF00', todos: []);
    expect(Task.fromJson(task.toJson()), task);
  });
}
