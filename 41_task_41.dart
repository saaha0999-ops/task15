import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { int tab=0; final names=['Главная','Поиск','Уведомления','Профиль']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:Text(names[tab])),body:ListView.builder(key:PageStorageKey(names[tab]),itemCount:60,itemBuilder:(c,i)=>ListTile(title:Text('${names[tab]} — запись ${i+1}'))),bottomNavigationBar:BottomNavigationBar(currentIndex:tab,onTap:(v)=>setState(()=>tab=v),items:const [BottomNavigationBarItem(icon:Icon(Icons.home),label:'Главная'),BottomNavigationBarItem(icon:Icon(Icons.search),label:'Поиск'),BottomNavigationBarItem(icon:Icon(Icons.notifications),label:'Уведомления'),BottomNavigationBarItem(icon:Icon(Icons.person),label:'Профиль')])); }
