import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {

  bool isdarkmode;
  HomeScreen({super.key, this.isdarkmode = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    bool isdarkmode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Widget App'),
        actions: [
          IconButton(
            onPressed: (){
              setState(() {
                !isdarkmode;
              });
            }, 
            icon: Icon(Icons.dark_mode))
        ],
        ),
        body: Center(
          child: Column(
            children: [
              Text('Hello World!'),
              FilledButton(
                onPressed: () {},
                child: Text('Click me')
              )
            ],
          ),
        ),
      );
  }
}