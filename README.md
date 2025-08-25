## Setting up

**First add the bloc dependency**

https://pub.dev/packages/flutter_bloc/install

**Then add the provider to the Main**

```dart
MultiBlocProvider(
        providers: [BlocProvider(create: (context) => BlocClass())],
        child: HomeScreen(),
```

## Managing the State

when managing the state class, extend the class to cubit and specify the type. For me it’s list of **`TodoObj`**

```dart
class BlocClass extends Cubit<List<TodoObj>> {
  BlocClass() : super([TodoObj(isDone: false, title: 'simple task')]);
```

Also add constructor like such with the **`super`** syntax

## Accessing Bloc methods other way

**`onPressed: () => context.read<BlocClass>().addTodo("New task")`**

## Display Widget

It’s using two types 

- **First type (`BlocClass`)**: This is the **Bloc/Cubit class** itself
- **Second type (`List<TodoObj>`)**: This is the **state type** that the Bloc manages

```dart
BlocBuilder<BlocClass, List<TodoObj>>(
          builder: (context, state) {
            return ListView.builder(
```

## What `emit()` does:

1. **Updates the state**: It changes the current state of your Cubit/Bloc to the new value you pass to it
2. **Notifies listeners**: It automatically notifies all widgets listening to this Cubit that the state has changed
3. **Triggers rebuilds**: Any `BlocBuilder`, `BlocListener`, or `BlocConsumer` widgets will rebuild with the new state
