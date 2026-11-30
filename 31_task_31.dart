import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final player=GlobalKey(); bool pip=false; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('PiP — Reparenting')),body:Stack(children:[ListView(children:List.generate(20,(i)=>ListTile(title:Text('Контент страницы ${i+1}')))),Positioned(right:pip?12:60,bottom:pip?12:160,child:GestureDetector(onTap:()=>setState(()=>pip=!pip),child:Container(key:player,width:pip?130:220,height:pip?90:124,color:Colors.black,child:const Center(child:Icon(Icons.play_circle,color:Colors.white,size:40)))))])); }
