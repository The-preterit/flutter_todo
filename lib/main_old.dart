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
  bool isChecked = false;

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
              child: ListView(
                children: [
                  Card(
                    child: ListTile(
                      contentPadding: EdgeInsets.only(right: 15, left: 15),
                      leading: SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          checkColor: Colors.white,
                          // fillColor: WidgetStateProperty.resolveWith(getColor),
                          value: isChecked,
                          side: BorderSide(color: Colors.black),
                          onChanged: (bool? value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                          activeColor: Colors.black,
                        ),
                      ),
                      title: Text(
                        'This is an example of task #1',
                        style: TextStyle(fontSize: 12),
                      ),
                      trailing: Icon(Icons.close, size: 15),
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.black)
                      ),
                    ),
                  ),

                  Card(
                    child: ListTile(
                      contentPadding: EdgeInsets.only(right: 15, left: 15),
                      leading: SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          checkColor: Colors.white,
                          // fillColor: WidgetStateProperty.resolveWith(getColor),
                          value: isChecked,
                          side: BorderSide(color: Colors.black),
                          onChanged: (bool? value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                          activeColor: Colors.black,
                        ),
                      ),
                      title: Text(
                        'This is an example of task #2f',
                        style: TextStyle(fontSize: 12),
                      ),
                      trailing: Icon(Icons.close, size: 15),
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.black)
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      )
      );
  }
}
