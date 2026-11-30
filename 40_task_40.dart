import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}


class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
 final draftKey=GlobalKey(); bool second=false;
 @override Widget build(BuildContext c)=>Scaffold(
  appBar:AppBar(title:const Text('Черновик между вкладками')),
  body:Column(children:[
   Row(children:[
    TextButton(onPressed:()=>setState(()=>second=false),child:const Text('Входящие')),
    TextButton(onPressed:()=>setState(()=>second=true),child:const Text('Черновики'))
   ]),
   Expanded(child:Stack(children:[
    if(!second)const Center(child:Text('Входящие')),
    if(second)const Center(child:Text('Вкладка черновиков'))
   ])),
   if(!second)TextField(key:draftKey,maxLines:3,decoration:const InputDecoration(hintText:'Черновик письма')),
   if(second)TextField(key:draftKey,maxLines:3,decoration:const InputDecoration(hintText:'Черновик письма')),
   ElevatedButton(onPressed:()=>setState(()=>second=!second),child:const Text('Переместить редактор'))
  ])
 );
}
