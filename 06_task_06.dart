import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final colors=[Colors.blue,Colors.orange,Colors.green,Colors.purple]; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Перестановка цветных карточек')),body:ReorderableListView(children:[for(int i=0;i<colors.length;i++)Container(key:ValueKey(colors[i].value),height:75,margin:const EdgeInsets.all(8),color:colors[i],child:Center(child:Text('Карточка ${i+1}',style:const TextStyle(color:Colors.white,fontSize:20))))],onReorder:(a,b)=>setState((){if(b>a)b--;final x=colors.removeAt(a);colors.insert(b,x);}))); }
