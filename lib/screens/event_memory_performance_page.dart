import 'package:lianlian_shiguang/l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'event_memory_collection_page.dart';
class EventMemoryPerformancePage extends StatelessWidget {
  final String imageUrl, memoryTitle;
  const EventMemoryPerformancePage({super.key,required this.imageUrl,required this.memoryTitle});
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(memoryTitle)),body:SafeArea(child:Column(children:[Expanded(child:Center(child:InteractiveViewer(child:Image.network(imageUrl,fit:BoxFit.contain,errorBuilder:(_,__,___)=>Text(appL10n.limited_memory_image_retry))))),Padding(padding:const EdgeInsets.all(12),child:Text(appL10n.limited_memory_saved)),FilledButton(onPressed:()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const EventMemoryCollectionPage())),child:Text(appL10n.limited_memory_view_collection)),const SizedBox(height:16)])));
}
