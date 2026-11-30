import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

Widget wrapExternal(Widget external,String id)=>KeyedSubtree(key:ValueKey(id),child:external);
class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { int tab=0; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('KeyedSubtree для WebView')),body:Column(children:[Row(children:[TextButton(onPressed:()=>setState(()=>tab=0),child:const Text('Вкладка 1')),TextButton(onPressed:()=>setState(()=>tab=1),child:const Text('Вкладка 2'))]),Expanded(child:wrapExternal(Container(color:Colors.blue.shade100,child:Center(child:Text('Заглушка WebView ${tab+1}'))),'webview-$tab'))])); }
