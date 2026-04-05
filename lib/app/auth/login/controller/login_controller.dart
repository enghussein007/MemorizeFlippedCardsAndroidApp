// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../shared/components/components.dart';
//
// class LoginController extends GetxController{
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   bool obscureText = true;
//   bool isLoading = false;
//   final formKey = GlobalKey<FormState>();
//
//
//
//
// // password visibility
//   void togglePasswordVisibility() {
//       obscureText = !obscureText;
//       update();
//   }
// // loading function
//   void loading(){
//     isLoading=!isLoading;
//     update();
//   }
//
// // login function
//   Future<void> login(context)async{
//     if (formKey.currentState!.validate()) {
//       loading();
//     try {
//       UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: emailController.text,
//         password:passwordController.text,
//       );
//       if (!userCredential.user!.emailVerified) {
//         // Email is not verified
//         // Send verification email again
//         await userCredential.user!.sendEmailVerification();
//         showDialog(context: context, builder:(context)=>message(title:'Warning',context:context,msg: 'Email is not verified.We have sent Verification email to you.Please verified',
//             icon: Icons.warning, color: Colors.yellow));
//           loading();
//       } else {
//         // get User name and save it in Shared preferences
//         CollectionReference fireStore =
//         FirebaseFirestore.instance.collection("users");
//         String userName =await fireStore.where('uid',isEqualTo: userCredential.user!.uid).get().then((value) => value.docs.first['name']);
//         userLogin?.setString('userName', userName);
//         // print(userName);
//         // print('String is ${userLogin!.getString('key')}');
//         //print(userCredential.user?.displayName);
//         Get.offAll(() => SystemReading(items: systems));
//       }
//     } on FirebaseAuthException catch (e) {
//
//       showDialog(context: context, builder: (context)=>message(title:'Error',context:context,msg:e.message.toString() , icon: Icons.error, color: Colors.red));
//         loading();
//
//     }}
//   }
//
//
//
//
// }