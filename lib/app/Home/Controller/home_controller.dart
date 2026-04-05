import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import '../../shared/components/constants/colors.dart';

class HomeController extends GetxController{

  final formKey = GlobalKey<FormState>();
  TextEditingController frontCardController = TextEditingController();
  TextEditingController backCardController = TextEditingController();
  Random random = Random();
  Color? color;
  Database? database;
  List notes =[];
  bool isSearching = false;

  void toggleSearch() async {
    isSearching = !isSearching;
    if (!isSearching) {
      notes = await getNotes();
    }
    update();
  }


   void createDatabase()async{
    database =await openDatabase(
        'notesApp.db',
        version: 1,
        onCreate:(database,version)async{
          await database.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY,
            colorIndex INTEGER,
            title TEXT,                        
            content TEXT,               
            date TEXT
                      )
        ''');
        },
        onOpen: (database)async{
          this.database =database;
          notes =await getNotes();
          update();
        }
    );
  }


  Future<void> insertNote(int colorIndex,String frontCard,String backCard,String date) async {
    await database?.transaction((txn) async {
      int id1 = await txn.rawInsert(
          'INSERT INTO notes(colorIndex, title, content, date) VALUES($colorIndex, "$frontCard", "$backCard", "$date")');
      //print('inserted1: $id1');

    });
  }

  Future<List> getNotes() async {
    List<Map> list = await database!.rawQuery('SELECT * FROM notes');
    return list;
  }

  Future<int> updateNote()async{

    int count = await database!.rawUpdate(
        'UPDATE Test SET name = ?, value = ? WHERE name = ?',
        ['updated name', '9876', 'some name']);
    print('updated: $count');
    return count;
  }

  deleteNote(int id)async{
    // Delete a record
    await database
    !.rawDelete('DELETE FROM notes WHERE id = ?', [id]);
    notes = await getNotes();
    update();
  }

  Future<void> searchCards(String query) async {
    // This finds any title that HAS the query string anywhere inside it
    notes = await database!.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    update();
  }


  @override
  void onInit() {
     createDatabase();
    super.onInit();
  }

  int changeIndex() {
     return random.nextInt(colors.length);
  }

  void randomColor(){
    color= Colors.primaries[Random().nextInt(Colors.primaries.length)];
    // print(color?.value);
    // print(calculateTextColor(color!));
    update();

  }
  //to check the font color to be white or black
  Color calculateTextColor(Color background) {
    return background.computeLuminance() >= 0.5 ? Colors.black : Colors.white;
  }

  void openBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
          color: Colors.grey[300],
        ),
        margin:  const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: frontCardController,
                decoration:  InputDecoration(labelText: "3".tr),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'This field must not be empty';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: backCardController,
                keyboardType: TextInputType.text,
                decoration:  InputDecoration(labelText: "4".tr),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'This field must not be empty';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async{
                  if (formKey.currentState!.validate()) {
                    // Perform your save logic here
                    await insertNote(changeIndex(),frontCardController.text,backCardController.text, DateTime.now().toString().substring(0,19));
                     notes =await getNotes();
                    Get.back(); // Close the bottom sheet
                    update();
                    frontCardController.clear();
                    backCardController.clear();
                  }
                },
                child:  Text("5".tr),
              ),
            ],
          ),
        ),
      ),
    );
  }
}








