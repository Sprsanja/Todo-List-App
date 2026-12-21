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

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          leading: IconButton(
            onPressed: (){},
            icon: const Icon(Icons.menu),
          ),
          title: const Text(
            "Todo list",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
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
                      ),
                    ),
                    const Text(
                      "Your remaining tasks : ",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(
                      height: 300,
                      child: ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: tasks[index].isComplete,
                                  onChanged: (value) {
                                    setState(() {
                                      tasks[index].isComplete = value!;
                                    });
                                  },
                                ),
                                Text(tasks[index].title),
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
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "Completed task: ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(
                      height: 250,
                    )

                  ],
                ),
              ),
            ]
        )
    );
  }
}
