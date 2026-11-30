import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final tiles=List.generate(8,(i)=>'Виджет ${i+1}'); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Сетка с перестановкой')),body:GridView.count(crossAxisCount:2,children:[for(final t in tiles)Draggable<String>(data:t,feedback:Material(child:Card(child:Padding(padding:const EdgeInsets.all(24),child:Text(t)))),child:DragTarget<String>(onAcceptWithDetails:(d)=>setState((){final a=tiles.indexOf(t),b=tiles.indexOf(d.data);tiles[b]=t;tiles[a]=d.data;}),builder:(c,_,__)=>Card(key:ValueKey(t),child:Center(child:Text(t)))))])); }
