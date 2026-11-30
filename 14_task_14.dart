import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final rows=List.generate(12,(i)=>'Позиция ${i+1}'); final selected=<String>{}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Пакетное удаление')),floatingActionButton:FloatingActionButton(onPressed:()=>setState(()=>rows.removeWhere(selected.contains)),child:const Icon(Icons.delete)),body:ListView(children:[for(final r in rows)CheckboxListTile(key:ValueKey(r),title:Text(r),value:selected.contains(r),onChanged:(v)=>setState(()=>v!?selected.add(r):selected.remove(r)))])); }
