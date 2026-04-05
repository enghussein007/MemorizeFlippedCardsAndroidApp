// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../shared/components/components.dart';
//
// class RegisterScreen extends StatelessWidget {
//    const RegisterScreen({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<RegisterController>(
//       init: RegisterController(),
//       builder: (controller){
//         return Scaffold(
//           appBar: AppBar(
//             title: const Text('Register'),
//           ),
//           body: Form(
//             key: controller.formKey,
//             child: Center(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Column(
//                     children: <Widget>[
//                       const SizedBox(
//                         height: 20.0,
//                       ),
//                       controller.isLoading==true?dialogMessage(context:context,msg: 'Loading...')
//                           :const Image(
//                         image: AssetImage('images/logo.png'),
//                         height: 110.0,
//                       ),
//                       const SizedBox(
//                         height: 20.0,
//                       ),
//                       TextFormField(
//                         onTapOutside: (event){
//                           //new way 2023 to cancel text editing box after finish
//                           FocusManager.instance.primaryFocus!.unfocus();
//                         },
//                         controller: controller.nameController,
//                         keyboardType: TextInputType.text,
//                         validator: (value) {
//                           if (value!.isEmpty) {
//                             return 'Name must not be empty';
//                           }
//                           return null;
//
//                         },
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(
//                             //IconBroken.Message,
//                               Icons.person
//                           ),
//                           labelText: 'Name',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 10.0,
//                       ),
//                       TextFormField(
//                         onTapOutside: (event){
//                           //new way 2023 to cancel text editing box after finish
//                           FocusManager.instance.primaryFocus!.unfocus();
//                         },
//                         controller: controller.emailController,
//                         keyboardType: TextInputType.emailAddress,
//                         validator: (value) {
//                           if (value!.isEmpty) {
//                             return 'Email must not be empty';
//                           }
//
//                           // Use a regular expression to validate the email format
//                           final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//                           if (!emailRegex.hasMatch(value)) {
//                             return 'Please enter a valid email';
//                           }
//                           // Check if the email domain is siemens-energy.com
//                           if (!value.endsWith('@siemens-energy.com')) {
//                             return 'Please enter a siemens-energy.com email';
//                           }
//                           return null;
//
//                         },
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(
//                             //IconBroken.Message,
//                               Icons.email
//                           ),
//                           labelText: 'Email',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 10.0,
//                       ),
//                       TextFormField(
//                         onTapOutside: (event){
//                           FocusManager.instance.primaryFocus!.unfocus();
//                         },
//                         controller: controller.passwordController,
//                         keyboardType: TextInputType.visiblePassword,
//                         obscureText: controller.obscureText1,
//                         validator: (value) {
//                           if (value!.isEmpty) {
//                             return 'Password must not be empty';
//                           }
//                           return null;
//                         },
//                         decoration:   InputDecoration(
//                           prefixIcon: const Icon(
//                               Icons.lock
//                           ),
//                           suffixIcon: IconButton(
//                             icon: Icon(controller.obscureText1 ? Icons.visibility : Icons.visibility_off),
//                             onPressed: controller.togglePasswordVisibility1,
//                           ),
//                           labelText: 'Password',
//                           border: const OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 10.0,
//                       ),
//                       TextFormField(
//                         onTapOutside: (event){
//                           //new way 2023 to cancel text editing box after finish
//                           FocusManager.instance.primaryFocus!.unfocus();
//                         },
//                         controller: controller.confirmPasswordController,
//                         keyboardType: TextInputType.visiblePassword,
//                         obscureText: controller.obscureText2,
//                         validator: (value) {
//                           if (value!.isEmpty) {
//                             return 'Password must not be empty';
//                           }
//                           if (value != controller.passwordController.text) {
//                             return 'Passwords do not match';
//                           }
//                           return null;
//                         },
//                         decoration:   InputDecoration(
//                           prefixIcon: const Icon(
//                               Icons.lock
//                           ),
//                           suffixIcon: IconButton(
//                             icon: Icon(controller.obscureText2 ? Icons.visibility : Icons.visibility_off),
//                             onPressed: controller.togglePasswordVisibility2,
//                           ),
//                           labelText: 'Confirm Password',
//                           border: const OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 20.0,
//                       ),
//
//                       defaultButton(
//                         function: ()  {
//                               controller.signup(context);
//                         },
//                         text: 'Register',
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }
//     );
//   }
// }