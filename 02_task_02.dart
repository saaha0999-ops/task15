import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
 final values=[18,7,12]; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Независимые секундомеры')),body:Column(children:[
  for(int i=0;i<values.length;i++) Card(key:ValueKey('timer-$i'),child:ListTile(title:Text('Таймер ${i+1}: ${values[i]} сек'),trailing:IconButton(icon:const Icon(Icons.add),onPressed:()=>setState(()=>values[i]++)))),
  ElevatedButton(onPressed:()=>setState(()=>values.sort()),child:const Text('Сортировать по времени'))
 ]));
}
