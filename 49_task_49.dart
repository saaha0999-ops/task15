import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Тестирование по Key')),body:Center(child:ElevatedButton(key:const ValueKey('btn_checkout'),onPressed:()=>ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content:Text('Заказ оформлен'))),child:const Text('Оформить заказ')))); }
