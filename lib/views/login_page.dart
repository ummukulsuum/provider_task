// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:provider_practice/controller/dynamic_controller.dart';

// class Home extends StatelessWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton:Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           FloatingActionButton(onPressed: (){
//             context.read<Controlling>().increase();
//           },
//           child: Icon(Icons.add),
//           ),
//           SizedBox(height: 10,),
//           FloatingActionButton(onPressed: (){
//             context.read<Controlling>().decrease();
//           },
//           child: Icon(Icons.remove),)
//         ],
//       ),

//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Consumer<Controlling>(builder:(context, value, child) => Text('${value.count}') )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider_practice/views/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  @override
  void dispose() {
    namecontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                  hintText: 'username',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: passwordcontroller,
                decoration: InputDecoration(
                  hintText: "password",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            ElevatedButton(
            onPressed: ()async{
              String name=namecontroller.text.trim();
              String password=passwordcontroller.text.trim();

              if (name.isNotEmpty&&password.isNotEmpty) {

                SharedPreferences pref=await SharedPreferences.getInstance();

                await pref.setString('name', name);
                await pref.setString('pass', password);
                await pref.setBool('isLoggedIn', true);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomePage()));
              }
              else{
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('invalid')));
              }
            },
            child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
