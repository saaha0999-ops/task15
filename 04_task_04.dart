import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Product { Product(this.id,this.name,this.rating); final int id; final String name; int rating; }
class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
 final products=[Product(1,'Клавиатура',3),Product(2,'Мышь',4),Product(3,'Монитор',5)];
 @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Рейтинг товаров')),body:ListView(children:[for(final p in products)ListTile(key:ValueKey(p.id),title:Text(p.name),trailing:Row(mainAxisSize:MainAxisSize.min,children:List.generate(5,(i)=>InkWell(onTap:()=>setState(()=>p.rating=i+1),child:Icon(i<p.rating?Icons.star:Icons.star_border,color:Colors.amber)))))]));
}
