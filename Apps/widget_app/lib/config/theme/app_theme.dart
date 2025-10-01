import 'package:flutter/material.dart';

const Color _customColor = Color.fromARGB(255, 175, 46, 132);
const List<Color> _colorTheme =[

  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {

  final int selectColor;
  final bool isDarkmode;

  AppTheme({this.isDarkmode =false, this.selectColor=0}):assert(selectColor >=0 && selectColor <= _colorTheme.length - 1, 'Selecciona un valor entre 0 y ${_colorTheme.length - 1}');


  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorTheme[selectColor],
      brightness: isDarkmode ? Brightness.dark : Brightness.light
    );
  }

}
