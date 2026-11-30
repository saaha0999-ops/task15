import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final songs=['Открытие','В пути','Финал','На бис']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Плейлист — перетаскивание')),body:ReorderableListView(children:[for(final s in songs)ListTile(key:ValueKey(s),title:Text(s),leading:const Icon(Icons.music_note),trailing:const Icon(Icons.drag_handle))],onReorder:(a,b)=>setState((){if(b>a)b--;songs.insert(b,songs.removeAt(a));}))); }
