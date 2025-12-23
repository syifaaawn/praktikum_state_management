import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/task_data.dart';

// Halaman Utama
class TaskScreen extends StatelessWidget {
  const TaskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Mengakses data taskCount langsung dari Provider
        title: Text(
          'Provider To-Do (${Provider.of<TaskData>(context).taskCount})',
        ),
        backgroundColor: Colors.indigo,
      ),
      body: Consumer<TaskData>(
        // Consumer hanya me-rebuild bagian ini saja saat data berubah
        builder: (context, taskData, child) {
          // Jika data kosong
          if (taskData.taskCount == 0) {
            return const Center(
              child: Text('Belum ada tugas'),
            );
          }

          return ListView.builder(
            itemCount: taskData.taskCount,
            itemBuilder: (context, index) {
              final task = taskData.tasks[index];

              // Menggunakan CheckboxListTile
              return ListTile(
              leading: Checkbox(
                value: task.isDone,
                onChanged: (value) {
                  taskData.toggleTask(index);
                },
              ),
              title: Text(
                task.name,
                style: TextStyle(
                  decoration: task.isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  taskData.deleteTask(index);
                },
              ),
            );

            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
        onPressed: () {
          // Buka BottomSheet untuk menambah task
          showModalBottomSheet(
            context: context,
            builder: (context) => const AddTaskSheet(),
          );
        },
      ),
    );
  }
}

// Widget Input (Bisa dipisah ke file lain)
class AddTaskSheet extends StatelessWidget {
  const AddTaskSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String newTaskTitle = '';

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Tambah Tugas',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, color: Colors.indigo),
          ),
          TextField(
            autofocus: true,
            textAlign: TextAlign.center,
            onChanged: (newText) {
              // Menyimpan input user
              newTaskTitle = newText;
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            child: const Text('Add'),
            onPressed: () {
              if (newTaskTitle.isNotEmpty) {
                // Menambahkan data via Provider
                Provider.of<TaskData>(context, listen: 
                false,).addTask(newTaskTitle);

                // Tutup modal
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
