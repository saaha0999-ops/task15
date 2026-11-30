import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final editor=GlobalKey(); bool pinned=false; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Перемещение редактора')),body:Column(children:[if(!pinned)Expanded(child:_field()),const Spacer(),if(pinned)_field(),ElevatedButton(onPressed:()=>setState(()=>pinned=!pinned),child:Text(pinned?'Вернуть в ленту':'Закрепить в футере'))])); Widget _field()=>TextField(key:editor,maxLines:3,decoration:const InputDecoration(hintText:'Черновик комментария',border:OutlineInputBorder())); }
