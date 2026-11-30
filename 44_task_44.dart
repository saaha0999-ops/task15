import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Сохранение категорий')),body:ListView(children:[for(int i=0;i<8;i++)ExpansionTile(key:PageStorageKey('category-$i'),title:Text('Категория ${i+1}'),children:[const ListTile(title:Text('Подкатегория A')),const ListTile(title:Text('Подкатегория B'))])])); }
