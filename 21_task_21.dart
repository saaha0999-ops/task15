import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final target=GlobalKey(); Rect? rect; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Spotlight onboarding')),body:Stack(children:[Center(child:ElevatedButton(key:target,onPressed:(){final box=target.currentContext!.findRenderObject() as RenderBox;final p=box.localToGlobal(Offset.zero);setState(()=>rect=p&box.size);},child:const Text('Добавить в корзину'))),if(rect!=null)Positioned(left:rect!.left,top:rect!.bottom+8,child:const Material(elevation:6,child:Padding(padding:EdgeInsets.all(12),child:Text('Нажмите здесь, чтобы продолжить'))))])); }
