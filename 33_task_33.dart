import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Hero Animation')),body:GridView.count(crossAxisCount:2,children:[for(int i=1;i<=4;i++)InkWell(onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>_Detail(id:i))),child:Hero(tag:'book-$i',child:Card(child:Column(children:[const Icon(Icons.menu_book,size:90),Text('Книга $i')]))))])); }
class _Detail extends StatelessWidget { const _Detail({required this.id}); final int id; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(),body:Center(child:Hero(tag:'book-$id',child:const Icon(Icons.menu_book,size:220)))); }
