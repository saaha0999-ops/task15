import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { List<int> cells=[1,2,3,4,5,6,7,8,9,10,11,12,13,14,0,15]; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Пятнашки')),body:Column(children:[GridView.count(shrinkWrap:true,crossAxisCount:4,children:[for(final n in cells)InkWell(key:ValueKey(n),onTap:()=>_move(n),child:Container(margin:const EdgeInsets.all(3),color:n==0?Colors.transparent:Colors.blue,child:Center(child:Text(n==0?'': '$n',style:const TextStyle(color:Colors.white,fontSize:24)))))]),Text(cells.take(15).toList().asMap().entries.every((e)=>e.value==e.key+1)?'Победа!':'Нажимайте соседние плитки') ])); } void _move(int n){final i=cells.indexOf(n),z=cells.indexOf(0);if((i%4-z%4).abs()+(i~/4-z~/4).abs()==1)setState((){cells[z]=cells[i];cells[i]=0;});}
