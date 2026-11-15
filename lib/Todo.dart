import 'package:flutter/material.dart';

class Todolist extends StatefulWidget {
  const Todolist({super.key});

  @override
  State<Todolist> createState() => _TodoState();
}

class _TodoState extends State<Todolist> {
  final List<String> task = [];
  bool showInput = false;
  final TextEditingController controller = TextEditingController();

  void add_task()
  {
    setState(() {
      task.add(controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        toolbarHeight: 80,
        title: Text(
          'TODO',
          style: TextStyle(
            fontWeight: FontWeight(1000),
            fontSize: 30,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Padding(padding: EdgeInsets.all(10), child:  Text(
                'Task',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight(1000)
                ),
              ),
    ),
              Spacer(),
              IconButton(onPressed: (){
                setState(() {
                  showInput = !showInput;
                });
              }, icon: Icon(Icons.add)),
            ],
          ),
          Divider(
            thickness: 2,
            color: Colors.black,
          ),

          if (showInput)
            TextField(
              onSubmitted: (value) {
                add_task();

              },
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Enter your task...',
                border: OutlineInputBorder(),
              ),
            ),


          Expanded(child: ListView.builder(
            itemCount: task.length,
            itemBuilder: (context, index)
              {
                return TodoBox(
                  task: task[index],
                  onDelete: (){
                    setState(() {
                      task.removeAt(index);
                    });
                  },
                );
              }
          ))
    ]
    )
    );
  }
}

class TodoBox extends StatefulWidget {
  final VoidCallback onDelete;
  const TodoBox({
    super.key,
    required this.task,
    required this.onDelete,
  });

  @override
  State<TodoBox> createState() => _TodoBoxState();
  final String task;
}

class _TodoBoxState extends State<TodoBox>{
  bool isComplete = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.blue,
          boxShadow:
          [
            BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                offset: Offset(0, 3)
            )
          ]
      ),
      child: Row(
        children: [
          Checkbox(value: isComplete, onChanged: (value){
            setState(() {
              if (value == true)
                {
                  widget.onDelete();
                }
            });
          }),

          Text(widget.task)
        ],
      ),
    );
  }
}