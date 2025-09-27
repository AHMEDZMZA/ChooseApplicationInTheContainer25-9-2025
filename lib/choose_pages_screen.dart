import 'package:flutter/material.dart';
import 'choose_pages_listview.dart';

class ChoosePagesScreen extends StatelessWidget {
  const ChoosePagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Please Choose Pages",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ChoosePagesListview(),
      ),
    );
  }
}
