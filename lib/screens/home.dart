import 'dart:developer';

import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Bar'),
        backgroundColor: Colors.blueGrey,
        elevation: 2.0,
      ),
      backgroundColor: Colors.grey,
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Clicks',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '20',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 25,
                color: Colors.deepPurple,
                fontWeight: FontWeight.w300,
              ),
            ),
            Text('Im a Column children'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          log('FAB Clicked');
        },
        backgroundColor: Colors.amberAccent,
        tooltip: "Add",
        child: Icon(Icons.add),
      ),
    );
  }
}
