import 'dart:io';

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {


  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Unitecnar App'),
          actions: [
            IconButton(
              onPressed: () {
                exit(0);
              },
              icon: Icon(Icons.exit_to_app))
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$counter',style: TextStyle(fontSize: 30)),
              Text('Clik${counter ==1 ? '' : 's'}',style: TextStyle(fontSize: 15)),
              

            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomBottom(icon: Icons.plus_one_rounded,onPressed: () {
              setState(() {
                counter++;
              });
            },),
            SizedBox(height: 10),
            CustomBottom(icon: Icons.exposure_minus_1_rounded,onPressed: () {
              setState(() {
                if(counter ==0)  return;
                counter--;
              });
            },),
            SizedBox(height: 10),
            CustomBottom(icon: Icons.refresh_rounded, onPressed: () {
              setState(() {
                counter=0;
              });
            },)
          ],
        ),
        );
  }
}

class CustomBottom extends StatelessWidget {

  final IconData icon;
  final VoidCallback? onPressed;

  const CustomBottom({
    super.key, 
    required this.icon,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: StadiumBorder(),
      elevation: 10,
      backgroundColor: Colors.cyan,
      onPressed: onPressed,
      child: Icon(icon)
      );
  }
}