import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final todo=['Спроектировать экран','Написать код']; final done=['Создать репозиторий']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Канбан-доска')),body:Row(children:[_lane('В работе',todo),_lane('Готово',done)])); Widget _lane(String title,List<String> list)=>Expanded(child:DragTarget<String>(onAcceptWithDetails:(d)=>setState((){todo.remove(d.data);done.remove(d.data);list.add(d.data);}),builder:(c,_,__)=>Card(child:Column(children:[Text(title,style:Theme.of(c).textTheme.titleLarge),for(final x in list)LongPressDraggable<String>(data:x,feedback:Material(child:Chip(label:Text(x))),child:Chip(label:Text(x)))])))); }
