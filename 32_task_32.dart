import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { bool compact=false; final selected=<String>{'Цена'}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Адаптивные фильтры'),actions:[IconButton(icon:const Icon(Icons.phone_android),onPressed:()=>setState(()=>compact=!compact))]),body:compact?Align(alignment:Alignment.bottomCenter,child:Container(color:Colors.amber.shade100,child:_filters())):Row(children:[SizedBox(width:220,child:_filters()),const Expanded(child:Center(child:Text('Каталог товаров')))])); Widget _filters()=>Column(mainAxisSize:MainAxisSize.min,children:[for(final x in ['Цена','Бренд','Наличие'])CheckboxListTile(title:Text(x),value:selected.contains(x),onChanged:(v)=>setState(()=>v!?selected.add(x):selected.remove(x)))]); }
