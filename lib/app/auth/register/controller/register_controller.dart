// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../shared/components/components.dart';
// import '../../login/view/login_screen.dart';
//
// class RegisterController extends GetxController{
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();
//   bool isLoading = false;
//   bool obscureText1 = true;
//   bool obscureText2 = true;
//   String uid='';
//   final formKey = GlobalKey<FormState>();
//
//
// //  password visibility
//   void togglePasswordVisibility1() {
//       obscureText1 = !obscureText1;
//       update();
//   }
//   void togglePasswordVisibility2() {
//       obscureText2 = !obscureText2;
//       update();
//   }
// //  loading function
//   void loading(){
//     isLoading=!isLoading;
//     update();
//   }
//
// // registerName at fireStore
//   Future registerName(String name)async{
//     CollectionReference fireStore =
//     FirebaseFirestore.instance.collection("users");
//     await fireStore.add({
//       'name': name,
//       'uid': uid,
//       'email':emailController.text
//     }).then((value) {
//       //print('Success $value');
//     }).catchError((e) {
//       //print('Error in add note process is ${e.toString()}');
//     });
//   }
//
// // signup function
//   Future<void> signup(context)async{
//     if (formKey.currentState!.validate()) {
//     loading();
//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: emailController.text,
//         password: passwordController.text,
//       ).then((value) {
//           uid =value.user!.uid;
//         value.user!.sendEmailVerification().then((value) =>
//             showDialog(context: context, builder:(context)=>message(title: 'success',
//                 msg: 'We have sent a verification email.Please verify', icon: Icons.check_circle, color: Colors.green)
//             )
//
//         ).then((value)async {
//           await registerName(nameController.text.toUpperCase()).then((value) => Get.offAll(() => LoginScreen()));
//
//         }
//         );});
//       loading();
//     } on FirebaseAuthException catch (e) {
//       showDialog(context: context, builder: (context)=>message(title:'Error',context:context,msg:e.message.toString() , icon: Icons.error, color: Colors.red));
//       loading();
//     }
//   }}
//   }
//
//
