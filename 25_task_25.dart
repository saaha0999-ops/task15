import 'package:flutter/material.dart';
import 'dart:ui' as ui;

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final boundary=GlobalKey(); String status=''; Future<void> capture() async {final obj=boundary.currentContext!.findRenderObject() as RenderRepaintBoundary;final image=await obj.toImage(pixelRatio:2);final data=await image.toByteData(format:ui.ImageByteFormat.png);setState(()=>status='PNG сформирован: ${data!.lengthInBytes} байт (для записи нужен путь/плагин)');} @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Экспорт визитки')),body:Column(children:[RepaintBoundary(key:boundary,child:const Card(child:Padding(padding:EdgeInsets.all(32),child:Column(children:[Icon(Icons.badge,size:48),Text('Иван Иванов'),Text('Разработчик Flutter')])))),ElevatedButton(onPressed:capture,child:const Text('Сформировать PNG')),Text(status)])); }
