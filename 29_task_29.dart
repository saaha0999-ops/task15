import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final key=GlobalKey(); Offset? point; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Тултип с указателем')),body:Stack(children:[Center(child:ElevatedButton(key:key,onPressed:(){final b=key.currentContext!.findRenderObject() as RenderBox;final p=b.localToGlobal(Offset.zero);setState(()=>point=Offset(p.dx+b.size.width/2,p.dy));},child:const Text('Целевая кнопка'))),if(point!=null)Positioned(left:point!.dx-65,top:point!.dy-65,child:Column(children:[CustomPaint(size:const Size(20,12),painter:_Triangle()),Container(padding:const EdgeInsets.all(10),color:Colors.black87,child:const Text('Подсказка',style:TextStyle(color:Colors.white)))]))])); }
class _Triangle extends CustomPainter { @override void paint(Canvas c,Size s){final p=Paint()..color=Colors.black87;c.drawPath(Path()..moveTo(0,0)..lineTo(s.width,0)..lineTo(s.width/2,s.height)..close(),p);} @override bool shouldRepaint(covariant CustomPainter old)=>false; }
