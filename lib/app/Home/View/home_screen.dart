import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/home_controller.dart';
import 'flippedCardWidget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return  GetBuilder<HomeController>(
      init: HomeController(),
      builder: (HomeController controller) {
        return Scaffold(
          floatingActionButton: FloatingActionButton(
            backgroundColor: controller.color,
            onPressed: () {
              controller.randomColor();
              controller.openBottomSheet();
          },child: const Icon(Icons.add),),
          appBar: AppBar(
            title: controller.isSearching
                ? TextField(
                    autofocus: true,
                    decoration:  InputDecoration(
                      hintText: "2".tr,
                      border: InputBorder.none,
                    ),
                    onChanged: (query) async {
                      await controller.searchCards(query);
                    },
                  )
                :  Text("1".tr),
            actions: [
              IconButton(
                  onPressed: () {
                    controller.toggleSearch();
                  },
                  icon: Icon(
                      controller.isSearching ? Icons.close : Icons.search))
            ],
          ),
          body: controller.notes.isEmpty?const Center(child: Text('No Notes Found',style: TextStyle(decoration: TextDecoration.underline,color: Colors.indigo,fontWeight: FontWeight.bold,fontSize: 18),))
              :ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context,index)=>Dismissible(
                onDismissed: (i){
                  controller.deleteNote(controller.notes[index]['id']);
                },
                key: Key(controller.notes[index].toString()),
                child: GestureDetector(
                  onLongPress: (){
                
                  },
                    child: FlippedCardWidget(note:controller.notes[index])),
              ),
              separatorBuilder: (context,index)=>const Divider(thickness: 2,),
              itemCount: controller.notes.length)
        );
      }
    );
  }
}
