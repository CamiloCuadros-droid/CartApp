import 'package:flutter/material.dart';
import './widgets/CustomCard.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
            title: const Text('AppBar Demo'),
            actions: <Widget>[
              IconButton(onPressed: () {}, icon: Icon(Icons.access_alarm)),
              IconButton(onPressed: () {}, icon: Icon(Icons.phone)),
            ],

            bottom: TabBar(
              tabs: <Widget>[
                Tab(icon: const Icon(Icons.cloud_circle_outlined)),
                Tab(icon: const Icon(Icons.beach_access_sharp)),
                Tab(icon: const Icon(Icons.brightness_5_sharp)),
              ],
            ),
          ),

          body: Center(child: Column(children: [
            Customcard(
              title: "Hola", 
              subtitle: "Lindos", 
              icon: Icons.abc,
              )
            ],
           )),

          bottomNavigationBar: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home), 
                label: 'Home'
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.business),
                label: 'Business',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.school),
                label: 'School',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
