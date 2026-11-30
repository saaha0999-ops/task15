import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final product=GlobalKey(),cart=GlobalKey(); String info=''; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Fly animation'),actions:[Padding(key:cart,padding:const EdgeInsets.all(16),child:const Icon(Icons.shopping_cart))]),body:Column(children:[const SizedBox(height:60),ElevatedButton(key:product,onPressed:(){final a=product.currentContext!.findRenderObject() as RenderBox;final b=cart.currentContext!.findRenderObject() as RenderBox;final p=a.localToGlobal(Offset.zero),q=b.localToGlobal(Offset.zero);setState(()=>info='Товар: $p → Корзина: $q');},child:const Text('Товар — добавить')),Text(info)])); }
