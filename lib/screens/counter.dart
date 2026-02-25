import 'dart:developer';

import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  final int initialValue;

  const CounterPage({super.key, required this.initialValue});

  @override
  State<StatefulWidget> createState() {
    return CounterPageState();
  }
}

class CounterPageState extends State<CounterPage> {
  late int counter;

  @override
  void initState() {
    super.initState();
    counter = widget.initialValue;
    log('initial state ${widget.initialValue}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter App',
          style: TextStyle(
            color: Colors.deepPurple,
            fontFamily: 'roboto',
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.limeAccent,
      ),
      body: Center(child: Text('$counter', style: TextStyle(fontSize: 40))),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              counter--;
              setState(() {});
              log('Counter: $counter');
            },
            backgroundColor: Colors.yellowAccent,
            child: const Icon(Icons.minimize, color: Colors.deepOrange),
          ),
          const SizedBox(width: 20, height: 20,), // 'Spacer'
          FloatingActionButton(
            onPressed: () {
              counter++;
              setState(() {});
              log('Counter: $counter');
            },
            backgroundColor: Colors.yellowAccent,
            child: const Icon(Icons.add, color: Colors.deepOrange),
          ),


        ],
      ),
    );
  }
}
