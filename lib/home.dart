import 'package:flutter/material.dart';
import 'Drawer.dart';
import 'Todo.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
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
            onpressed: (){},
            icon: const Icon(Icons.add),
            iconSize: 28,
         ),
        ],
        SizedBox(width: 8),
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
                  "Your remaining tasks",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ]
      )
      ),
  }
}
