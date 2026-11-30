import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

final scaffoldKey=GlobalKey<ScaffoldState>();
class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(key:scaffoldKey,appBar:AppBar(title:const Text('GlobalKey<ScaffoldState>'),leading:IconButton(icon:const Icon(Icons.menu),onPressed:()=>scaffoldKey.currentState!.openDrawer())),drawer:const Drawer(child:Center(child:Text('Боковое меню'))),body:Center(child:ElevatedButton(onPressed:()=>scaffoldKey.currentState!.openDrawer(),child:const Text('Открыть Drawer извне')))); }
