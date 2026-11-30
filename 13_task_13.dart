import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final mails=['Письмо от деканата','Чек из магазина','Новости проекта']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Почта — свайп для удаления')),body:ListView(children:[for(final m in mails) Dismissible(key:ValueKey(m),background:Container(color:Colors.red,alignment:Alignment.centerLeft,child:const Icon(Icons.delete,color:Colors.white)),onDismissed:(_)=>setState(()=>mails.remove(m)),child:ListTile(title:Text(m),leading:const Icon(Icons.mail))) ])); }
