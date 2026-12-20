import 'package:flutter/material.dart';
import 'Drawer.dart';
import 'Todo.dart'

class Home extends StatelessWidget {
  const Home({super.key});
  @overwrite
  Widgit Builder(Buildcontext context)
  {
    return Scaffold(
      appBar: Appbar(
        leading: IconButton(
          OnPressed() {}, 
          icon: const Icon(Icons.menu),
          )
        title: const Text(
          "Todo list"
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            ),
          ),
        actions[
          IconButton(
            Onpressed(){},
            icon: const Icon(Icons.add),
            iconSize = 28,
         )
        ]
        SizeBox(width: 8),
        ),
      );
  }
    
}
