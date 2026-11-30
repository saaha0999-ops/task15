import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('1000 элементов — ValueKey')),body:ListView.builder(itemCount:1000,itemBuilder:(c,i)=>ListTile(key:ValueKey(i),title:Text('Элемент $i'),subtitle:const Text('Локальный ключ вместо GlobalKey')))); }
