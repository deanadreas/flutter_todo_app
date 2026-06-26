import 'package:flutter/material.dart';
import 'package:flutter_todo_app/util/todo_tile.dart';
import 'package:flutter_todo_app/util/dialog_box.dart';
import 'package:flutter_todo_app/data/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  final DatabaseService _dbService = DatabaseService();
  //  List<Map<String, dynamic>> toDoList = [
  //   {'task': 'Go to home', 'isCompleted': false},
  //   {'task': 'Go to GYM', 'isCompleted': false},
  //   {'task': 'Go back to School', 'isCompleted': true},
  // ];

  List<Map<String, dynamic>> toDoList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodos(); // Fetch data when the page loads
  }

  void _loadTodos() async {
    setState(() => isLoading = true);
    final data = await _dbService.fetchTodos();
    setState(() {
      toDoList = data;
      isLoading = false;
    });
  }

  // Toggle check box on backend
  void checkBox(int index, bool? value) async {
    final todo = toDoList[index];
    final int todoId = todo['id'];
    final String currentTask = todo['task'];
    final bool newStatus = value ?? false;

    // Optimistically update the local UI instantly so the user feels no lag
    setState(() {
      toDoList[index]['isCompleted'] = newStatus;
    });

    // Make the backend call in the background
    bool success = await _dbService.updateTodoStatus(todoId, currentTask, newStatus);
    
    // If it fails, revert the change or reload to keep data synchronized
    if (!success) {
      _loadTodos();
    }
  }

  // Delete task from backend
  void delete(int index) async {
    final int todoId = toDoList[index]['id'];

    // Optimistically remove from local state
    setState(() {
      toDoList.removeAt(index);
    });

    // Delete it forever from database
    bool success = await _dbService.deleteTodo(todoId);
    
    // If backend delete failed, reload the full list to restore it to the UI
    if (!success) {
      _loadTodos();
    }
  }

  void saveTask() async {
    if (_controller.text.trim().isEmpty) return;
    
    Navigator.of(context).pop(); // Close dialog box
    bool success = await _dbService.addTodo(_controller.text);
    
    if (success) {
      _controller.clear();
      _loadTodos(); // Refresh the list from backend
    }
  }

  

  void newTask() {
    showDialog(
      context: context,
      builder: (context) => DialogBox(
        controller: _controller,
        onSave: saveTask,
        onCancel: () => Navigator.of(context).pop(),
      )
    );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text('To - Do', style: TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.grey[800],
        )),
        backgroundColor: Colors.grey[400],
        elevation: 16,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: newTask,
        child: Icon(Icons.add)
      ),
      body: Visibility(
        visible: !isLoading,
        replacement: const Center(
          child: CircularProgressIndicator()
        ),
        child: ListView.builder(
          itemCount: toDoList.length,
          itemBuilder: (context, index) {
            return TodoTile(
              taskName: toDoList[index]['task'],
              isCompleted: toDoList[index]['isCompleted'],
              onChanged: (value) => checkBox(index, value),
              onPressed: () => delete(index)
            );
          }
        )
      )
    );
  }
}
