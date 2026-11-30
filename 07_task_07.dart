import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final values=['Первое поле','Второе поле']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Счётчик символов')),body:ListView(children:[for(int i=0;i<values.length;i++)_CounterField(key:ValueKey('field-$i'),label:values[i]),ElevatedButton(onPressed:()=>setState(()=>values.add('Новое поле')),child:const Text('Добавить поле'))])); }
class _CounterField extends StatefulWidget { const _CounterField({super.key,required this.label}); final String label; @override State<_CounterField> createState()=>_CounterFieldState(); }
class _CounterFieldState extends State<_CounterField>{String value='';@override Widget build(BuildContext c)=>ListTile(title:Text(widget.label),subtitle:TextField(maxLength:100,onChanged:(v)=>setState(()=>value=v)),trailing:Text('${100-value.length}')); }
