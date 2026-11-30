import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),useMaterial3:true), home: const Demo());
}

class KeyFactory { static ValueKey<String> entity(String type,Object id)=>ValueKey<String>('$type::$id'); static ValueKey<String> composite(String type,List<Object> parts)=>ValueKey<String>('$type::${parts.join("::")}'); }
class Demo extends StatelessWidget { const Demo({super.key}); @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('KeyFactory')),body:ListView(children:[for(final id in [101,102,103])ListTile(key:KeyFactory.entity('user',id),title:Text('Пользователь $id')),ListTile(key:KeyFactory.composite('order',[2026,15,'A']),title:const Text('Заказ 2026 / 15 / A'))])); }
