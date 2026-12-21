import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {

    final uncompletedTasks = tasks
        .where((task) => !task.isComplete)
        .toList();

    final completedTasks = tasks
        .where((task) => task.isComplete)
        .toList();

    return Scaffold(
      backgroundColor: Color(0xFF171717),
        appBar: AppBar(
          backgroundColor: Color(0xFFB94E20),
          leading: IconButton(
            onPressed: (){},
            icon: const Icon(Icons.menu),
          ),
          title: const Text(
            "Todo list",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF2F0ED)
            ),
          ),
          actions:[
            IconButton(
              onPressed: () {
                final controller = TextEditingController();

                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("New task"),
                      content: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          hintText: "Enter task name",
                        ),
                      ),
                      actions: [
                        TextButton(onPressed: (){
                          String taskName = controller.text;

                          TodoTask newTask = TodoTask(title: taskName);
                          setState(() {
                            tasks.add(newTask);
                            Navigator.pop(context);
                          });

                        }, child:
                        Text(
                          "Save",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        )
                        )
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.add),
              iconSize: 28,
            ),
            SizedBox(width: 8,)
          ],
        ),
        body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Uncompleted Tasks",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF2F0ED)
                      ),
                    ),
                    const Text(
                      "Your remaining tasks : ",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFA3A3A3),
                      ),
                    ),
                    Container(
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: Color(0xFFB94E20),
                      ),
                      child: ListView.builder(
                        itemCount: uncompletedTasks.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFE87532),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: uncompletedTasks[index].isComplete,
                                  onChanged: (value) {
                                    setState(() {
                                      uncompletedTasks[index].isComplete = value!;
                                    });
                                  },
                                ),
                                Text(uncompletedTasks[index].title),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Text(
                      "Finished Task",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Color(0xFFF2F0ED),
                      ),
                    ),
                    Text(
                      "Completed task: ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFFA3A3A3),
                      ),
                    ),

                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: Color(0xFFB94E20),
                  ),

                      child: ListView.builder(
                        itemCount: completedTasks.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFE87532),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: true,
                                  onChanged: (value) {},
                                ),
                                Text(
                                  completedTasks[index].title,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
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
              ),
            ]
        )
    );
  }
}
