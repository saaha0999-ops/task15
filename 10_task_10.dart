import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final settings={'Новости':true,'Реклама':false,'Обновления':true}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Push-уведомления')),body:ListView(children:[for(final e in settings.entries)SwitchListTile(key:ValueKey(e.key),title:Text(e.key),value:e.value,onChanged:(v)=>setState(()=>settings[e.key]=v))])); }
