import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Folder { Folder(this.name,this.children); final String name; final List<Folder> children; }
class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Древовидный каталог')),body:ListView(children:[_folder(Folder('Документы',[Folder('Учёба',[]),Folder('Работа',[])])),_folder(Folder('Изображения',[Folder('Фото',[]),Folder('Скриншоты',[])]))])); Widget _folder(Folder f)=>ExpansionTile(key:ObjectKey(f),title:Text(f.name),children:[for(final x in f.children)_folder(x)]); }
