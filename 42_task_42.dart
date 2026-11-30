import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Кинотеатр — вложенные списки')),body:ListView(children:[for(int row=0;row<10;row++)Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Padding(padding:const EdgeInsets.all(8),child:Text('Подборка ${row+1}')),SizedBox(height:110,child:ListView.builder(key:PageStorageKey('carousel-$row'),scrollDirection:Axis.horizontal,itemCount:15,itemBuilder:(c,i)=>Container(width:130,margin:const EdgeInsets.all(5),color:Colors.primaries[(i+row)%Colors.primaries.length],child:Center(child:Text('Фильм ${i+1}')))))]))])); }
