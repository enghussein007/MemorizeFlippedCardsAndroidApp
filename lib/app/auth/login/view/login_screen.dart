// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../shared/components/components.dart';
// import '../../../shared/styles/colors.dart';
// import '../../register/view/register_screen.dart';
//
// class LoginScreen extends StatelessWidget {
//    const LoginScreen({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<LoginController>(
//       init: LoginController(),
//       builder: (controller) {
//         return Scaffold(
//           appBar: AppBar(
//             title: const Text('New Capital | Login'),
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
//                           : const Image(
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
//                         controller: controller.emailController,
//                         keyboardType: TextInputType.emailAddress,
//                         validator: (value) {
//                           if (value!.isEmpty) {
//                             return 'Email must not be empty';
//                           }
//                           // Use a regular expression to validate the email format
//                           final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//                           if (!emailRegex.hasMatch(value)) {
//                             return 'Please enter a valid email';
//                           }
//                           // Check if the email domain is siemens-energy.com
//                           // if (!value.endsWith('@siemens-energy.com')) {
//                           if (!value.endsWith('.com')) {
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
//                           //new way 2023 to cancel text editing box after finish
//                           FocusManager.instance.primaryFocus!.unfocus();
//                         },
//
//                         controller: controller.passwordController,
//                         keyboardType: TextInputType.visiblePassword,
//                         obscureText: controller.obscureText,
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
//                             icon: Icon(controller.obscureText ? Icons.visibility : Icons.visibility_off),
//                             onPressed: controller.togglePasswordVisibility,
//                           ),
//                           labelText: 'Password',
//                           border: const OutlineInputBorder(),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 20.0,
//                       ),
//
//                       defaultButton(
//                         function: () async {
//                             await controller.login(context);
//                         },
//                         text: 'Login',
//                       ),
//                       const SizedBox(
//                         height: 10.0,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text(
//                             "Don't have An account",
//                           ),
//                           const SizedBox(
//                             width: 5.0,
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Get.to( const RegisterScreen());
//                             },
//                             child:const Text(
//                                 'Register Now',
//                                 style: TextStyle(
//                                     color: energy,
//                                     fontWeight: FontWeight.bold
//                                 )
//                             ),
//                           ),
//                         ],
//                       ),
//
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