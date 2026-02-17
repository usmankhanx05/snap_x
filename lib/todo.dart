import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Todo extends StatefulWidget {
  const Todo({super.key});

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> {
  TextEditingController taskCont = TextEditingController();

  List<String> taskList = [];
  int? editingIndex; // if null = adding, value = editing

  // Load tasks when app starts
  Future<void> loadTasks() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    setState(() {
      taskList = sp.getStringList('tasks') ?? [];
    });
  }

  // Save tasks
  Future<void> saveTasks() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.setStringList('tasks', taskList);
  }

  // Add OR Update task
  void addOrUpdateTask() {
    String text = taskCont.text.trim();
    if (text.isEmpty) return;

    setState(() {
      if (editingIndex == null) {
        // CREATE
        taskList.add(text);
      } else {
        // UPDATE
        taskList[editingIndex!] = text;
        editingIndex = null;
      }

      saveTasks();
      taskCont.clear();
    });
  }

  // Edit button pressed
  void editTask(int index) {
    taskCont.text = taskList[index];
    editingIndex = index;
  }

  // Delete task
  void deleteTask(int index) {
    setState(() {
      taskList.removeAt(index);
      saveTasks();
    });
  }

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('snap_X', style: TextStyle(
        backgroundColor: Color(0XFF9575CD),
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 25
      ),))),
      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            TextField(
             controller: taskCont,
             decoration: const InputDecoration(
               hintText: 'Enter task',
               border: OutlineInputBorder(),

             ),
                          ),
            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: addOrUpdateTask,
              child: Text(editingIndex == null ? 'Add Task' : 'Update Task', style: TextStyle(
         color: Color(0XFF9575CD), fontSize: 20,
                fontWeight: FontWeight.bold
               ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: taskList.isEmpty
                  ? const Center(child: Text("No tasks yet"))
                  : ListView.builder(
                itemCount: taskList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(taskList[index]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => editTask(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => deleteTask(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
