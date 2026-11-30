import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class CardData { CardData(this.id,this.title); final String id,title; String period='Неделя'; }
class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final cards=[CardData('sales','Продажи'),CardData('users','Пользователи'),CardData('orders','Заказы')]; final expanded=GlobalKey(); bool full=false; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Конструктор дашборда')),body:Column(children:[Expanded(child:full?Center(child:_card(cards.first,expanded)):ReorderableListView(onReorder:(a,b)=>setState((){if(b>a)b--;cards.insert(b,cards.removeAt(a));}),children:[for(final x in cards)_card(x,ValueKey(x.id))])),Wrap(children:[IconButton(onPressed:()=>setState(()=>cards.add(CardData('card-${cards.length}','Новая карточка'))),icon:const Icon(Icons.add)),IconButton(onPressed:()=>setState(()=>cards.length>1?cards.removeLast():null),icon:const Icon(Icons.delete)),IconButton(onPressed:()=>setState(()=>full=!full),icon:Icon(full?Icons.fullscreen_exit:Icons.fullscreen))]) ])); Widget _card(CardData x,Key key)=>Card(key:key,child:Column(mainAxisSize:MainAxisSize.min,children:[ListTile(title:Text(x.title),trailing:DropdownButton<String>(value:x.period,items:['День','Неделя','Месяц'].map((p)=>DropdownMenuItem(value:p,child:Text(p))).toList(),onChanged:(v)=>setState(()=>x.period=v!))),SizedBox(height:90,child:Center(child:Text('График: ${x.period}',style:const TextStyle(fontSize:20))))])); }
