import 'package:get/get.dart';

class MyLocale implements Translations{
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "ar":{
      "1":"تطبيق بطاقات الحفظ",
      "2":"البحث...",
      "3":"محتوي البطاقة الامامية",
      "4":"محتوي البطاقة الخلفية",
      "5":"حفظ",

    },
    "en":{
      "1":"Memorise Cards App",
      "2":"Search...",
      "3":"Front Card Content",
      "4":"Back Card Content",
      "5":"Save",
    }
  };

}