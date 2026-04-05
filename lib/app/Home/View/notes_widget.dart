import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/components/constants/colors.dart';
import '../Controller/home_controller.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key, required this.note});
  final Map note;

  @override
  Widget build(BuildContext context) {
    HomeController controller = Get.put(HomeController());
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 8),
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 16,vertical: 22),
      decoration: BoxDecoration(
          color: colors[note['colorIndex']],
          borderRadius: BorderRadius.circular(10)
      ),
      height: 200,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("${note['title']}",style: const TextStyle(fontSize: 22,fontWeight: FontWeight.bold,),),
                    const SizedBox(height: 16,),
                    Text("${note['content']}",style: const TextStyle(fontSize: 16,),overflow: TextOverflow.ellipsis,maxLines: 3),
                  ],),
              ),
              Expanded(
                flex: 1,
                child: IconButton(onPressed: (){
                  controller.deleteNote(note['id']);
                }, icon: const Icon(Icons.delete),iconSize: 32,),
              )
            ],),
          const Spacer(),
          // Container(width:double.infinity,child: Text(DateTime.now().toString().substring(0,19),textAlign: TextAlign.end,style: TextStyle(fontWeight: FontWeight.bold)))
          SizedBox(width:double.infinity,child: Text("${note['date']}",textAlign: TextAlign.end,style: const TextStyle(fontWeight: FontWeight.bold)))
        ],
      ),

    );
  }
}
