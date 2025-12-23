import 'package:flutter/foundation.dart';
import 'dart:collection';
import '../model/task.dart'; // Import model Task

class TaskData extends ChangeNotifier {
  // Data Private
  // Sebelumnya final List<String> _tasks = [];
   
  // Sesudah menggunakan List of Object (Task)
  final List<Task> _tasks = [];

  // Getter (agar data tidak bisa diubah langsung dari luar tanpa fungsi add)
  UnmodifiableListView<Task> get tasks => UnmodifiableListView(_tasks);

  int get taskCount => _tasks.length;

  void addTask(String newTask) {
    // Menambahkan task baru ke dalam list
    _tasks.add(Task(name: newTask));
 
    // Memberitahu semua widget yang mendengarkan (Listeners) untuk rebuild
    notifyListeners();
  }

  // Method untuk mengubah status task (selesai / belum)
  void toggleTask(int index) {
    _tasks[index].toggleDone();
    notifyListeners();
  }

  void deleteTask(int index) {
    // Menghapus task berdasarkan index
    _tasks.removeAt(index);
    notifyListeners();
  }
}


