import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../styles/colors.dart';

Widget defaultButton({
  Color background = energy,
  double width = double.infinity,
  required var function,
  required String text,
}) =>
    Container(
      decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10.0)
      ),
      width: width,
      child: MaterialButton(
        onPressed: function,
        child: Center(
          child: Text(
            text.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0,color: Colors.white,
            ),
          ),
        ),
      ),
    );

//--------------------------------------------------

Widget defaultTextField({
  String? Function(String?)? validate,
  required TextEditingController control,
  var onFieldSubmit,
  var onFieldChange,
  IconData? suffix,
  var suffixPressed,
  required String label,
  required IconData icona,
  required TextInputType type,
  bool pwVisible = false,
  var onTap,
}) =>
    TextFormField(
      validator: validate,
      controller: control,
      obscureText: pwVisible,
      onFieldSubmitted: onFieldSubmit,
      onChanged: onFieldChange,
      onTap: onTap,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icona),
        suffixIcon: suffix != null
            ? IconButton(icon: Icon(suffix), onPressed: suffixPressed)
            : null,
        border: const OutlineInputBorder(),
      ),
    );

//------------------------------------------------------------

Widget defaultListItem(Map model, context) => Dismissible(
  key: UniqueKey(),

  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        CircleAvatar(
          radius: 40.0,
          child: Text('${model['time']}'),
        ),
        const SizedBox(
          width: 20.0,
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${model['title']}',
                style: const TextStyle(
                    fontSize: 20.0, fontWeight: FontWeight.bold),
              ),
              Text(
                '${model['data']}',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            //AppCubit.get(context).updateDatabase(status: 'done', id:model['id'],);
          },
          icon: const Icon(Icons.check_box),
          color: Colors.green,
        ),
        IconButton(
          onPressed: () {
            //AppCubit.get(context).updateDatabase(status: 'archived', id:model['id'],);
          },
          icon: const Icon(Icons.archive),
          color: Colors.black54,
        ),
      ],
    ),
  ),
  //key: Key(model['id'].toString()),
  onDismissed: (direction) {
    //AppCubit.get(context).deleteDatabase(id:model['id']);
  },
);

//-------------Navigator.push--------------

void navigateTo(context, widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

//-------------Navigator.push and replacement--------------

void navigateAndFinish(context, widget) => Navigator.pushAndRemoveUntil(
    context, MaterialPageRoute(builder: (context) => widget),
        (Route<dynamic> route) {
      return false;
    });

//------------------------------------------------------------

//-----------------API LESSONS----------------------------------

Widget buildArticlesItem(articles, context) => InkWell(
  onTap: () {
    // navigateTo(context, WebViewScreen(articles['url']));
    //Get.to(()=>WebViewScreen(articles['url']));
  },
  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        Container(
          width: 120.0,
          height: 120.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              image: DecorationImage(
                  image: articles['urlToImage'] == null
                      ? const NetworkImage(
                      'https://www.publicdomainpictures.net/pictures/280000/velka/not-found-image-15383864787lu.jpg')
                      : NetworkImage('${articles['urlToImage']}'),
                  fit: BoxFit.cover)),
        ),
        const SizedBox(
          width: 20.0,
        ),
        Expanded(
          child: SizedBox(
            height: 120.0,
            child: Column(
              //mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    '${articles['title']}',
                    style: Theme.of(context).textTheme.bodyLarge,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '${articles['publishedAt']}',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                )
              ],
            ),
          ),
        )
      ],
    ),
  ),
);

//-------------------Devider----
Widget divider() => Container(
  width: double.infinity,
  height: 3.0,
  color: Colors.grey,
);

//-------------------BottomSheetWidget----

//-------------------ItemShow

Widget itemShow({
  List<Map<String, Object?>>? level,
  var onTap,
}) =>
    ListView.separated(
      padding: const EdgeInsets.only(top: 8, left: 8, right: 8, bottom: 8),
      itemCount: level!.length,
      reverse: false,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          decoration: BoxDecoration(
              color:siemens,
              borderRadius:BorderRadius.circular(10.0)),
          child: ListTile(
            leading: GestureDetector(
              onTap: () {
                //Get.to(() => const SearchPage());
              },
              child: Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                alignment: Alignment.center,
                child: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.light_mode_outlined),
                ),
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios_outlined,
              color: Colors.white,
            ),
            title: Text(
              '${level[index]['kks']}',
              style: const TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              '${level[index]['designation']}',
              style: const TextStyle(color: Colors.white),
            ),
            onTap: () {
              onTap(index);
             // print('index of custom:$index');
            },
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(
        thickness: 2,
      ),
    );



// ------------Message Alert----------------------------

Widget message({context,required String msg,required IconData icon , required Color color,required String title,
  Function ?action
})=>AlertDialog(
  contentPadding: EdgeInsets.zero,
  title: Center(child: Text(title.toUpperCase())),
  content: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: color,
          size: 64,
        ),
        const SizedBox(height: 16),
        Text(textAlign: TextAlign.center,msg,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  ),
  actions: [
    Center(
      child: ElevatedButton(
        onPressed: () {
          Get.back();
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text('OK'),
      ),
    ),
  ],
);



// ------------------Loading Dialog ----------------------
Widget dialogMessage({context,required String msg})=>Dialog(
  child: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(textAlign: TextAlign.center,msg,
          style: const TextStyle(fontWeight: FontWeight.bold),),
        const SizedBox(height: 20),
        const CircularProgressIndicator()
      ],
    ),
  ),

);


// We use that for Downloading image it better than Widget Method cause it overlay screen with prevent accept tap on screen
// 16/11/2023
void showDownloading(context,msg){
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(msg,textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),),
              const SizedBox(height: 20),
              const CircularProgressIndicator()
            ],
          ),
        ),

      );
    },
  );

}









Widget checkWidget(List values , Function refresh ,String f, String l, String condition, row) => Row(
  children: [
    CheckboxMenuButton(
      value: condition == f ? true : false,
      onChanged: (val) {
          values[row['id'] - 1] = f;
          refresh();
          // print(widget.control![row['id'] - 1]);

      },
      child: Text(f),
    ),
    CheckboxMenuButton(
      value: condition == f ? false : true,
      onChanged: (val) {
          values[row['id'] - 1] = l;
          refresh();
          // print(widget.control![row['id'] - 1]);

      },
      child: Text(l),
    ),
  ],
);


Widget cemsCheckBoxWidget(List values , Function refresh ,row )=>Row(
  children: [
    Column(
      children: [
        const Expanded(child: Text('N2',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),
        Expanded(
          child: CheckboxMenuButton(
            value: values[row['id'] - 1][0] == 'YES' ? true : false,
            onChanged: (val) {

                if(val ==true){
                  values[row['id'] - 1][0] = 'YES';
                }else{
                  values[row['id'] - 1][0] = 'NO';
                }
                //  print(widget.values[row['id'] - 1]);
              refresh();
            },
            child: const Text('YES'),
          ),
        ),
      ],
    ),
    Column(
      children: [
        const Expanded(child: Text('Ref.',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),
        Expanded(
          child: CheckboxMenuButton(
            value: values[row['id'] - 1][1] == 'YES' ? true : false,
            onChanged: (val) {

                if(val ==true){
                  values[row['id'] - 1][1] = 'YES';
                }else{
                  values[row['id'] - 1][1] = 'NO';
                }
                //print(widget.values[row['id'] - 1]);
                refresh();
            },
            child: const Text('YES'),
          ),
        ),
      ],
    ),
    Column(
      children: [
        const Expanded(child: Text('Cal.',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),
        Expanded(
          child: CheckboxMenuButton(
            value: values[row['id'] - 1][2] == 'YES' ? true : false,
            onChanged: (val) {

                if(val ==true){
                  values[row['id'] - 1][2] = 'YES';
                }else{
                  values[row['id'] - 1][2] = 'NO';
                }
                //print(widget.values[row['id'] - 1]);
                refresh();

            },
            child: const Text('YES'),
          ),
        ),
      ],
    ),
  ],
);