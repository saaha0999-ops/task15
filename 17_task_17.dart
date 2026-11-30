import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { int next=4; final items=['Элемент 1','Элемент 2','Элемент 3']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Анимированное добавление')),floatingActionButton:FloatingActionButton(onPressed:()=>setState(()=>items.insert(0,'Элемент ${next++}')),child:const Icon(Icons.add)),body:AnimatedList(initialItemCount:items.length,key:ValueKey(items.length),itemBuilder:(c,i,a)=>SizeTransition(sizeFactor:a,child:ListTile(key:ValueKey(items[i]),title:Text(items[i]))))); }
