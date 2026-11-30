import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final controller=PageController(); int index=0; final slides=['Акция недели','Новинки','Скидки']; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Промо-карусель')),body:Column(children:[Expanded(child:PageView(controller:controller,onPageChanged:(v)=>setState(()=>index=v),children:[for(final s in slides)Container(key:ValueKey(s),color:Colors.primaries[slides.indexOf(s)%Colors.primaries.length],child:Center(child:Text(s,style:const TextStyle(fontSize:28,color:Colors.white))))])),Text('Слайд ${index+1} из ${slides.length}'),ElevatedButton(onPressed:()=>setState(()=>slides.add('Новая акция')),child:const Text('Обновить данные'))])); }
}
