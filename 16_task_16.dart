import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Product { Product(this.id,this.name,this.price,this.rating,this.date); final int id; final String name; final double price; final int rating; final int date; }
class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final products=[Product(1,'Монитор',30000,5,3),Product(2,'Мышь',4000,4,2),Product(3,'Клавиатура',7000,5,1)]; final fav=<int>{2}; String sort='Цена'; @override Widget build(BuildContext c){final p=[...products]..sort((a,b)=>sort=='Цена'?a.price.compareTo(b.price):sort=='Рейтинг'?b.rating.compareTo(a.rating):b.date.compareTo(a.date));return Scaffold(appBar:AppBar(title:const Text('Сортировка каталога')),body:Column(children:[DropdownButton(value:sort,items:['Цена','Рейтинг','Новизна'].map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(v)=>setState(()=>sort=v!)),for(final x in p)ListTile(key:ValueKey(x.id),title:Text(x.name),subtitle:Text('${x.price.toInt()} ₽ • ${x.rating}★'),trailing:IconButton(icon:Icon(fav.contains(x.id)?Icons.favorite:Icons.favorite_border),onPressed:()=>setState(()=>fav.contains(x.id)?fav.remove(x.id):fav.add(x.id))))]));} }
