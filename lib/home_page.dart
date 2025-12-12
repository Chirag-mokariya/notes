import 'package:flutter/material.dart';
import 'package:notes/db_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes"),
        centerTitle: true,
        backgroundColor: Color(0xffdac88b),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xffdac88b),
        child: Icon(Icons.note_add, color: Colors.black),
      ),
      body: Text("Hello"),
    );
  }
}
