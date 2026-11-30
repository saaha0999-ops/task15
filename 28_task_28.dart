import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: Demo());
}

class Player extends StatefulWidget { const Player({super.key}); @override PlayerState createState()=>PlayerState(); }
class PlayerState extends State<Player> { bool playing=true; void pause()=>setState(()=>playing=false); @override Widget build(BuildContext c)=>ListTile(leading:Icon(playing?Icons.play_arrow:Icons.pause),title:Text(playing?'Воспроизведение':'Пауза')); }
class Demo extends StatelessWidget { Demo({super.key}); final key=GlobalKey<PlayerState>(); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Доступ к State плеера')),body:Column(children:[Player(key:key),ElevatedButton(onPressed:()=>key.currentState?.pause(),child:const Text('Принудительная пауза'))])); }
