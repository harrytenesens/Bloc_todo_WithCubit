import 'package:bloc_test/state_management.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final controller = TextEditingController();

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<BlocClass, List<TodoObj>>(
          builder: (context, state) {
            return ListView.builder(
              itemCount: state.length,
              itemBuilder:
                  (context, int index) => CheckboxListTile(
                    title: Text(state[index].title),
                    secondary: IconButton(
                      onPressed: () => context.read<BlocClass>().delTodo(index),
                      icon: Icon(Icons.delete),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    value: state[index].isDone,
                    onChanged:
                        (value) => context.read<BlocClass>().toggleTodo(index),
                  ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read<BlocClass>().openfield(context, controller);
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
