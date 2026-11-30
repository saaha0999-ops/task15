import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class Demo extends StatefulWidget { const Demo({super.key}); @override State<Demo> createState()=>_DemoState(); }
class _DemoState extends State<Demo> { final form=GlobalKey<FormState>(); final first=GlobalKey(); final scroll=ScrollController(); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Прокрутка к ошибке')),body:Form(key:form,child:ListView(controller:scroll,padding:const EdgeInsets.all(16),children:[for(int i=0;i<12;i++)Padding(key:i==9?first:null,padding:const EdgeInsets.symmetric(vertical:12),child:TextFormField(decoration:InputDecoration(labelText:'Поле ${i+1}'),validator:(v)=>i==9&&(v==null||v.isEmpty)?'Заполните поле':null)),ElevatedButton(onPressed:(){if(!form.currentState!.validate()){final ctx=first.currentContext;if(ctx!=null)Scrollable.ensureVisible(ctx,duration:const Duration(milliseconds:400));}},child:const Text('Проверить форму'))]))); }
