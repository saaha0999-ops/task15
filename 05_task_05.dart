import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Article { Article(this.id,this.title); final int id; final String title; }
class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
 final query=TextEditingController(); final articles=[Article(1,'Настройка Flutter'),Article(2,'Работа с Keys'),Article(3,'Архитектура приложения')]; final opened=<int>{};
 @override Widget build(BuildContext c){final visible=articles.where((a)=>a.title.toLowerCase().contains(query.text.toLowerCase())).toList();return Scaffold(appBar:AppBar(title:const Text('Аккордеоны и поиск')),body:Column(children:[Padding(padding:const EdgeInsets.all(8),child:TextField(controller:query,decoration:const InputDecoration(hintText:'Поиск статьи'),onChanged:(_)=>setState((){}))),Expanded(child:ListView(children:[for(final a in visible)ExpansionTile(key:ValueKey(a.id), initiallyExpanded:opened.contains(a.id),title:Text(a.title),onExpansionChanged:(v)=>setState(()=>v?opened.add(a.id):opened.remove(a.id)),children:[const Padding(padding:EdgeInsets.all(16),child:Text('Содержимое статьи. Состояние привязано к ID статьи.'))])]))]));}
}
