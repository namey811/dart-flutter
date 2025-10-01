import 'package:flutter/material.dart';
import 'package:widget_app/config/theme/app_theme.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  bool isdarkmode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(isDarkmode:isdarkmode, selectColor: 3).theme(),
      home: Scaffold(
        appBar: AppBar(title: Text('Widget App'),
        actions: [
          IconButton(
            onPressed: (){
              setState(() {
                isdarkmode = !isdarkmode;
              });
            }, 
            icon: Icon(isdarkmode ? Icons.dark_mode : Icons.light_mode))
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
      )
    );
  }
}
