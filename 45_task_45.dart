import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { RangeValues range=const RangeValues(100,900); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Кэш фильтров')),body:Center(child:ElevatedButton(onPressed:()async{final result=await showDialog<RangeValues>(context:c,builder:(d)=>AlertDialog(title:const Text('Цена'),content:StatefulBuilder(builder:(c,set)=>RangeSlider(values:range,min:0,max:1000,onChanged:(v)=>set(()=>range=v))),actions:[TextButton(onPressed:()=>Navigator.pop(d,range),child:const Text('Сохранить'))]));if(result!=null)setState(()=>range=result);},child:Text('Цена: ${range.start.round()}–${range.end.round()}')))); }
