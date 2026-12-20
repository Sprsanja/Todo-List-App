
import 'package:flutter/material.dart';
import 'Drawer.dart';
import 'Todo.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class TodoTask {
  String title;
  bool isComplete;

  TodoTask({
    required this.title,
    this.isComplete = false,
  });
}

class _HomeState extends State<Home> {
  List<TodoTask> tasks = [];

  void _addTask() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("New task"),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: "Enter task name",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                controller.dispose();
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                final title = controller.text.trim();

                if (title.isNotEmpty) {
                  setState(() {
                    tasks.add(TodoTask(title: title));
                  });
                }

                Navigator.pop(dialogContext);
                controller.dispose();
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blue.shade500,
        foregroundColor: Colors.white,
        toolbarHeight: 80,
        centerTitle: true,

        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: const Icon(Icons.menu),
          ),
        ),

        title: const Text(
          'HOME',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
          ),
        ),

        actions: [
          IconButton(
            onPressed: _addTask,
            icon: const Icon(Icons.add),
            iconSize: 28,
          ),
        ],
      ),

      drawer: MenuDrawer(),

      body: Column(
        children: [
          Row(
            children: [
              const Padding(
                padding: EdgeInsets.all(10),
                child: Text(
                  'DAILIES',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: _addTask,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          const Divider(
            thickness: 3,
            color: Colors.black,
          ),

          const Taskbox(),

          const Divider(thickness: 2),

          const Padding(
            padding: EdgeInsets.all(12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Uncompleted Tasks",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: tasks[index].isComplete,
                        onChanged: (value) {
                          setState(() {
                            tasks[index].isComplete = value ?? false;
                          });
                        },
                      ),

                      Expanded(
                        child: Text(
                          tasks[index].title,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Taskbox extends StatefulWidget {
  const Taskbox({super.key});

  @override
  State<Taskbox> createState() => _TaskboxState();
}

class _TaskboxState extends State<Taskbox> {
  bool _isWalked = false;
  bool _drank = false;
  bool _homeWork = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(20),
      color: Colors.blue,

      child: Column(
        children: [
          _buildTaskRow('Walk 5Km : ', _isWalked, (value) {
            setState(() => _isWalked = value);
          }),

          const Divider(thickness: 2, color: Colors.white),

          _buildTaskRow('Drink 3L : ', _drank, (value) {
            setState(() => _drank = value);
          }),

          const Divider(thickness: 2, color: Colors.white),

          _buildTaskRow('Home Work : ', _homeWork, (value) {
            setState(() => _homeWork = value);
          }),
        ],
      ),
    );
  }

  Widget _buildTaskRow(
      String title,
      bool value,
      Function(bool) onChanged,
      ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),

        const Spacer(),

        Checkbox(
          value: value,
          activeColor: Colors.white,
          checkColor: Colors.blue,
          side: const BorderSide(
            color: Colors.white,
            width: 2,
          ),
          onChanged: (newValue) {
            onChanged(newValue ?? false);
          },
        ),
      ],
    );
  }
}
