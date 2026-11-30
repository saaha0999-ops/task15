import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { Key animationKey=UniqueKey(); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Перезапуск анимации')),body:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[TweenAnimationBuilder<double>(key:animationKey,tween:Tween(begin:0,end:6.28),duration:const Duration(seconds:2),builder:(c,v,child)=>Transform.rotate(angle:v,child:child),child:const Icon(Icons.celebration,size:100,color:Colors.orange)),ElevatedButton(onPressed:()=>setState(()=>animationKey=UniqueKey()),child:const Text('Повторить салют'))]))); }
