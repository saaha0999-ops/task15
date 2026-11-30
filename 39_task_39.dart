import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { double split=.5; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Слайдер сравнения')),body:Column(children:[Expanded(child:Stack(children:[Positioned.fill(child:Container(color:Colors.blue.shade100,child:const Center(child:Text('Экран A',style:TextStyle(fontSize:30))))),ClipRect(child:Align(alignment:Alignment.centerLeft,widthFactor:split,child:Container(width:double.infinity,color:Colors.orange.shade100,child:const Center(child:Text('Экран B',style:TextStyle(fontSize:30))))))])),Slider(value:split,onChanged:(v)=>setState(()=>split=v))])); }
