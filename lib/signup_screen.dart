import 'package:flutter/material.dart';
import 'home_screen.dart';

class SignUpScreen extends StatelessWidget {
  final TextEditingController firstname = TextEditingController();
  final TextEditingController lastname = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirm = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("SignUp")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
        children: [
    Text("SignUp", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),

     TextField(controller: firstname, decoration: InputDecoration(labelText: "FirstName"),),
    TextField(controller: lastname, decoration: InputDecoration(labelText: "LastName"),),
    TextField(controller: email, decoration: InputDecoration(labelText: "Email"),),
    TextField(controller: password, decoration: InputDecoration(labelText: "Password"),),
    TextField(controller: confirm, decoration: InputDecoration(labelText: "Confirm"),),

          ElevatedButton(
            child: Text("Register"),
            onPressed: () {

              if (password.text != confirm.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Password does not match")),
                );
                return;
              }

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(
                    registeredEmail: email.text,
                    registeredPassword: password.text,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ),
    ),
    );
  }
}