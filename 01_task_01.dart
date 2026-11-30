import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
  final items=[['bread','Хлеб',false],['milk','Молоко',false],['tea','Чай',false],['fruit','Фрукты',false]];
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Покупки — ValueKey')),body:ListView(children:[
    for(final item in items) CheckboxListTile(key:ValueKey(item[0]),title:Text(item[1] as String),value:item[2] as bool,onChanged:(v)=>setState(()=>item[2]=v??false),secondary:IconButton(icon:const Icon(Icons.delete),onPressed:()=>setState(()=>items.remove(item)))
  ])]));
}
