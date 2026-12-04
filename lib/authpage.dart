import 'package:flutter/material.dart';
import 'utils.dart';

class Authpage extends StatefulWidget {
  const Authpage({super.key});

  @override
  State<Authpage> createState() => _AuthpageState();
}

ValueNotifier<bool> islogin = ValueNotifier(false);
//Textcontrollers for this page, 0=login email,login password,name, s email, s password
List<TextEditingController> textcontrollers = [
  TextEditingController(),
  TextEditingController(),
  TextEditingController(),
  TextEditingController(),
  TextEditingController(),
];

class _AuthpageState extends State<Authpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(
              top: MediaQuery.of(context).padding.top,
            ),
          ),
          Card(child: Text(" Welcome to T-zii")),
          Card(
            color: Colors.cyan,
            child: ListenableBuilder(
              listenable: islogin,
              builder: (context, value) {
                if (islogin.value) {
                  return Column(
                    children: [
                      Text("Email"),
                      buildGlassTextField(
                        textcontrollers[0],
                        "email",
                        Icons.email,
                      ),
                      SizedBox(height: 20),
                      Text("Password"),
                      buildGlassTextField(
                        textcontrollers[1],
                        "password",
                        Icons.password,
                      ),
                    ],
                  );
                }
                return Column(
                  children: [
                    Text("signup"),
                    Text("Name"),
                    buildGlassTextField(
                      textcontrollers[2],
                      "Your name",
                      Icons.account_box,
                    ),
                    Text("email"),
                    buildGlassTextField(
                      textcontrollers[3],
                      "password",
                      Icons.email,
                    ),
                    Text("Password"),
                    buildGlassTextField(
                      textcontrollers[4],
                      "strong password please",
                      Icons.password,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
