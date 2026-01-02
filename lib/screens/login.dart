
import 'package:flutter/material.dart';
import 'country.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  login(context) {
    print(emailController.text);
    print(passController.text);
    if (emailController.text == 'fariha@gmail.com' &&
        passController.text == '123') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (context) => const CountryScreen()),
      );

      const snackBar = SnackBar(
        content: Text('Yay! Loggin successful!'),
        duration: Duration(seconds: 3), 
      );

      
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      const snackBar = SnackBar(
        content: Text('Incorrect Password!'),
        duration: Duration(seconds: 3), 
      );

      
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),

          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/logo.jpg', width: 200),
                TextField(
                  controller: emailController,
                  obscureText: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    labelText: 'Email',
                  ),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    labelText: 'Password',
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 188, 128, 106),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    login(context);
                  },
                  child: Text('Login',style: TextStyle(fontWeight: FontWeight.bold,
                  color: Colors.black,fontSize: 18,),),
                ),
                SizedBox(height: 10),
                Text("Don't have an account."),
                TextButton(onPressed: () {}, child: Text("Register here.")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
