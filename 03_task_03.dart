import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> {
 final contacts=['+7 (900) 111-22-33','+7 (900) 222-33-44','+7 (900) 333-44-55'];
 @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Контакты с маской')),body:ListView(children:[
  for(final id in List.generate(contacts.length,(i)=>i)) Padding(padding:const EdgeInsets.all(8),child:TextFormField(key:ValueKey('contact-$id'),initialValue:contacts[id],keyboardType:TextInputType.phone,decoration:InputDecoration(labelText:'Телефон ${id+1}',border:const OutlineInputBorder()),onChanged:(v)=>contacts[id]=v)),
  ElevatedButton(onPressed:()=>setState(()=>contacts.removeLast()),child:const Text('Удалить последний контакт'))
 ]));
}
