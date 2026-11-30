import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final key=GlobalKey(); String result=''; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Высота контента')),body:Column(children:[Container(key:key,padding:const EdgeInsets.all(20),child:const Text('Очень полезный отзыв.\\nНесколько строк текста.\\nЕщё одна строка.')),ElevatedButton(onPressed:(){final b=key.currentContext!.findRenderObject() as RenderBox;setState(()=>result='Высота: ${b.size.height.toStringAsFixed(1)} px');},child:const Text('Измерить')),Text(result)])); }
