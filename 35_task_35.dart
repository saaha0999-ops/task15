import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { Key calculatorKey=UniqueKey(); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Сброс формы')),body:Column(children:[_Calculator(key:calculatorKey),ElevatedButton(onPressed:()=>setState(()=>calculatorKey=UniqueKey()),child:const Text('Сбросить состояние'))])); }
class _Calculator extends StatefulWidget { const _Calculator({super.key}); @override State<_Calculator> createState()=>_CalculatorState(); }
class _CalculatorState extends State<_Calculator>{double amount=0;@override Widget build(BuildContext c)=>Column(children:[Text('Сумма: ${amount.toStringAsFixed(0)}'),Slider(value:amount,max:100000, onChanged:(v)=>setState(()=>amount=v))]);}
