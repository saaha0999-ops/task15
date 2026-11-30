import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final card=GlobalKey(); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Контекстное меню')),body:Center(child:GestureDetector(key:card,onTap:(){final box=card.currentContext!.findRenderObject() as RenderBox;final p=box.localToGlobal(Offset.zero);showMenu(context:c,position:RelativeRect.fromLTRB(p.dx,p.dy+box.size.height,p.dx+box.size.width,p.dy),items:const [PopupMenuItem(child:Text('Открыть')),PopupMenuItem(child:Text('Поделиться'))]);},child:const Card(child:Padding(padding:EdgeInsets.all(28),child:Text('Нажмите на карточку')))))); }
