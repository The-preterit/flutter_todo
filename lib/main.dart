import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List App',
      home: ToDoPage(),
    );
  }
}


class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _ToDoPageState();
}


class _ToDoPageState extends State<ToDoPage> {
  // bool isChecked = false;
  int itemCount = 5;
  final tasks = [
    {
      'description': 'This is an example of task #1',
      'isCkecked': true
    },
    {
      'description': 'This is an example of task #2',
      'isCkecked': false
    },
    {
      'description': 'This is an example of task #3',
      'isCkecked': true
    },
    {
      'description': 'This is an example of task #4',
      'isCkecked': false
    },
    {
      'description': 'This is an example of task #5',
      'isCkecked': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      const Set<WidgetState> interactiveStates = <WidgetState>{
        WidgetState.pressed,
        WidgetState.hovered,
        WidgetState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return Colors.black;
      }
      return Colors.white;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SizedBox(height: 80),
            Text(
              'Your To Do',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Form(
              child: Row(
                spacing: 3,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Add new task',
                        // border: OutlineInputBorder(),
                        // focusedBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(color: Colors.blue, width: 2.0),
                        // ),
                        // floatingLabelStyle: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 30,
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () => {},
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.all(1),
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return Card(
                    child: ListTile(
                      contentPadding: EdgeInsets.only(right: 15, left: 15),
                      leading: SizedBox(
                        width: 25,
                        height: 20,
                        child: Checkbox(
                          checkColor: Colors.white,
                          // fillColor: WidgetStateProperty.resolveWith(getColor),
                          value: task['isCkecked'] as bool,
                          side: BorderSide(color: Colors.black),
                          onChanged: (bool? value) {
                            setState(() {
                              task['isCkecked'] = value!;
                            });
                          },
                          activeColor: Color.from(alpha: 1, red: 0.45, green: 0.45, blue: 0.45),
                        ),
                      ),
                      title: Text(
                        'This is an example of task #$index',
                        style: TextStyle(
                          fontSize: 12,
                          decoration: (task['isCkecked'] as bool) ? TextDecoration.lineThrough : TextDecoration.none,
                          color: (task['isCkecked'] as bool) ? Colors.grey : Colors.black
                        ),
                      ),
                      trailing: Icon(Icons.close, size: 15),
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Color.from(alpha: 1, red: 0.45, green: 0.45, blue: 0.45),)
                      ),
                    ),
                  );
                },
              ),
            ),

            Text(
              'Your remaining todos: ${tasks.where((task) => task['isCkecked'] == false).length}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontStyle: FontStyle.italic
              ),
            ),
            Text(
              '"Doing what you love is the cornerstone of having abundance in your life." - Wayne Dyer',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontStyle: FontStyle.italic
              ),
            ),
          ],
        ),
      )
      );
  }
}
