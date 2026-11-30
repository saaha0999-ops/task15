import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final bucket=PageStorageBucket(); bool logged=true; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Очистка PageStorage')),body:logged?PageStorage(bucket:bucket,child:ListView(key:const PageStorageKey('feed'),children:List.generate(40,(i)=>ListTile(title:Text('Лента ${i+1}'))))):const Center(child:Text('Вы вышли из аккаунта')),floatingActionButton:FloatingActionButton(onPressed:()=>setState(()=>logged=!logged),child:const Icon(Icons.logout))); }
