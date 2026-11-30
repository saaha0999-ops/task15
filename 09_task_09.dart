import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final tracks=[['a','Трек: Север'],['b','Трек: Дождь'],['c','Трек: Ночь']]; final progress={'a':.2,'b':.65,'c':.4}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Аудио-семплы')),body:ListView(children:[for(final t in tracks)ListTile(key:ValueKey(t[0]),title:Text(t[1]),subtitle:Slider(value:progress[t[0]]!,onChanged:(v)=>setState(()=>progress[t[0]]=v)) ,trailing:const Icon(Icons.play_arrow))])); }
