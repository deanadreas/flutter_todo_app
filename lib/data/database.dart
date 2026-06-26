import 'dart:convert';
import 'package:http/http.dart' as http;

class DatabaseService {
  // Use 'http://10.0.2.2:3000/api' if testing on an Android Emulator
  final String baseUrl = "http://localhost:3000/api";

  // 1. Fetch all Todos (GET /todos)
  Future<List<Map<String, dynamic>>> fetchTodos() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/todos'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = json.decode(response.body);
        
        // Remember how your Postman wrapper had a "data" key? We extract that here:
        if (decodedData['ok'] == true && decodedData['data'] != null) {
          List<dynamic> todos = decodedData['data'];
          return List<Map<String, dynamic>>.from(todos);
        }
      }
      return [];
    } catch (e) {
      print("Error fetching todos: $e");
      return [];
    }
  }

  // 2. Add a new Todo (POST /add_todo/)
  Future<bool> addTodo(String task) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/add_todo/'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "task": task,
          "isCompleted": false,
        }),
      );
      
      final Map<String, dynamic> decodedData = json.decode(response.body);
      return response.statusCode == 200 && decodedData['ok'] == true;
    } catch (e) {
      print("Error adding todo: $e");
      return false;
    }
  }
  // 3. Update a Todo's completion status (PUT /update_todo/:id)
  Future<bool> updateTodoStatus(int id, String task, bool isCompleted) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/update_todo/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "task": task,
          "isCompleted": isCompleted,
        }),
      );

      final Map<String, dynamic> decodedData = json.decode(response.body);
      return response.statusCode == 200 && decodedData['ok'] == true;
    } catch (e) {
      print("Error updating todo: $e");
      return false;
    }
  }

  // 4. Delete a Todo (DELETE /delete_todo/:id)
  Future<bool> deleteTodo(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/delete_todo/$id'));

      final Map<String, dynamic> decodedData = json.decode(response.body);
      return response.statusCode == 200 && decodedData['ok'] == true;
    } catch (e) {
      print("Error deleting todo: $e");
      return false;
    }
  }
}
