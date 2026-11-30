import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { bool grid=false; final items=List.generate(12,(i)=>'Товар ${i+1}'); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Список / сетка'),actions:[IconButton(icon:Icon(grid?Icons.list:Icons.grid_view),onPressed:()=>setState(()=>grid=!grid))]),body:grid?GridView.count(crossAxisCount:2,children:[for(final x in items)Card(key:ValueKey(x),child:Center(child:Text(x))) ]):ListView(children:[for(final x in items)ListTile(key:ValueKey(x),leading:const Icon(Icons.image),title:Text(x))])); }
