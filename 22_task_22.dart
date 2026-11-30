import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final key=GlobalKey<FormState>(); final pages=[['Имя','Фамилия'],['Email','Телефон'],['Город']]; int page=0; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Многошаговая анкета')),body:Form(key:key,child:ListView(padding:const EdgeInsets.all(16),children:[Text('Шаг ${page+1} из 3'),for(final label in pages[page])TextFormField(decoration:InputDecoration(labelText:label),validator:(v)=>v==null||v.isEmpty?'Обязательное поле':null),ElevatedButton(onPressed:(){if(key.currentState!.validate()){setState(()=>page=page<2?page+1:0);}},child:Text(page==2?'Проверить и начать заново':'Далее'))]))); }
