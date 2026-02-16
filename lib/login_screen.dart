// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'home_screen.dart';
//





import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snap_x/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailCont=TextEditingController();
  TextEditingController passCont=TextEditingController();
  TextEditingController ageCont=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Column(
        children: [
          
          TextField(
            controller: emailCont,
            decoration: InputDecoration(
              hintText: 'email'
            ),
          ),
          TextField(
            controller: passCont,
            decoration: InputDecoration(
                hintText: 'password'
            ),
          ),
          TextField(
            controller: ageCont,
            decoration: InputDecoration(
                hintText: 'password'
            ),
          ),


          TextButton(onPressed: () async {

            SharedPreferences sp=await SharedPreferences.getInstance();
            sp.setString('email', emailCont.text.toString());
            sp.setString('age', ageCont.text.toString());
            sp.setBool('isLogin', true);

            Navigator.push(context, MaterialPageRoute(
                builder: (context)=>HomeScreen()));

          }, child: Text('Login')),
          
        ],
      ),
    );
  }
}


















// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//
//   TextEditingController emailCont = TextEditingController();
//   TextEditingController passCont = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             TextField(
//               controller: emailCont,
//               decoration: const InputDecoration(
//                 labelText: "Email",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//
//             const SizedBox(height: 15),
//
//             TextField(
//               controller: passCont,
//               obscureText: true,
//               decoration: const InputDecoration(
//                 labelText: "Password",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: () async {
//                 SharedPreferences sp =
//                 await SharedPreferences.getInstance();
//
//                 // Save login status
//                 await sp.setBool('isLogin', true);
//
//                 // Go to Home
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const HomeScreen(),
//                   ),
//                 );
//               },
//               child: const Text("Login"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
