import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoObj {
  String title;
  bool isDone;
  TodoObj({required this.isDone, required this.title});
}

class BlocClass extends Cubit<List<TodoObj>> {
  BlocClass() : super([TodoObj(isDone: false, title: 'simple task')]);

 List<TodoObj> getCurrentList() => List.from(state);

  void addTodo(String title) {
    // List<TodoObj> currentList = List.from(state);
    final currentList = getCurrentList();
    currentList.add(TodoObj(isDone: false, title: title));
    emit(currentList);
  }

  void toggleTodo(int index) {
    final currentList = getCurrentList();
    // List<TodoObj> currentList = List.from(state);
    currentList[index].isDone = !currentList[index].isDone;
    emit(currentList);
  }

  void delTodo(int index){
    final currentList = getCurrentList();
    // List<TodoObj> currentList = List.from(state);
    currentList.removeAt(index);
    emit(currentList);
  }

  void openfield(BuildContext context, TextEditingController controller) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            content: TextField(controller: controller),
            actions: [
              TextButton(
                onPressed: () {
                  addTodo(controller.text);
                  Navigator.of(context).pop();
                  
                },
                child: Text('add'),
              ),
            ],
          ),
    );
  }
}
