import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final addresses=['Дом','Работа','Дача']; final choices=<String,String>{'Дом':'Курьер','Работа':'Самовывоз','Дача':'Почта'}; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Способ доставки')),body:ListView(children:[for(final a in addresses)Card(key:ValueKey(a),child:Column(children:[Text(a),RadioListTile<String>(value:'Курьер',groupValue:choices[a],onChanged:(v)=>setState(()=>choices[a]=v!),title:const Text('Курьер')),RadioListTile<String>(value:'Самовывоз',groupValue:choices[a],onChanged:(v)=>setState(()=>choices[a]=v!),title:const Text('Самовывоз'))]))])); }
