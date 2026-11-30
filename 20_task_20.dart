import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final messages=['Привет!','Как дела?','Отправил файл.']; final selected=<String>{}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Чат с пагинацией')),body:Column(children:[Expanded(child:ListView(reverse:true,children:[for(final m in messages.reversed)ListTile(key:ValueKey(m),title:Text(m),selected:selected.contains(m),onLongPress:()=>setState(()=>selected.add(m)))])),ElevatedButton(onPressed:()=>setState(()=>messages.addAll(['Старое сообщение A','Старое сообщение B'])),child:const Text('Загрузить историю вверх'))])); }
