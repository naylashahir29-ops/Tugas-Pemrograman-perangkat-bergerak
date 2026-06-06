import 'package:flutter/material.dart';
import 'soal1.dart';
import 'soal2.dart';
import 'soal3.dart';
import 'soal4.dart';
import 'soal5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final pages = const [
    Soal1Page(),
    Soal2Page(),
    Soal3Page(),
    Soal4Page(),
    Soal5Page(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Soal ${selectedIndex + 1}"),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Center(
                child: Text(
                  "Menu Soal",
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),
            menuItem("Soal 1", 0),
            menuItem("Soal 2", 1),
            menuItem("Soal 3", 2),
            menuItem("Soal 4", 3),
            menuItem("Soal 5", 4),
          ],
        ),
      ),
      body: pages[selectedIndex],
    );
  }

  Widget menuItem(String title, int index) {
    return ListTile(
      title: Text(title),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
        Navigator.pop(context);
      },
    );
  }
}