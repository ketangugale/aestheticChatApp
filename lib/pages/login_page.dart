import 'package:chatapp/components/my_button.dart';
import 'package:chatapp/components/my_textfield.dart';
import 'package:flutter/material.dart';

import '../services/auth/auth_services.dart';
class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
   LoginPage({super.key, required this.onTap});
   // tap to register page
  final void Function()? onTap;
   // login method
  void login(BuildContext context)async{
    // auth service
    final authServices = AuthServices();

    // try login
    try {
      await authServices.signInWithEmailAndPassword(_emailController.text, _pwController.text);
    }
    catch (e) {
      showDialog(context: context, builder: (context) => AlertDialog(
        title: Text(e.toString()),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo
            Icon(Icons.message,
            size: 60,
            color: Theme.of(context).colorScheme.primary,),
            const SizedBox(height: 50,),
            //welcome back message
            Text("Welcome back, you've been missed!",style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.primary),),
            const SizedBox(height: 50,),

            //email text field

            MyTextfield(hintText: "Email",onscureText: false,controller: _emailController,),
            const SizedBox(height: 10,),

            // pw textfield
            MyTextfield(hintText: "Password",onscureText: true,controller: _pwController,),
          const SizedBox(height: 25,),
            // login button
            MyButton(text: "Login", onTap: () => login(context)),

             const SizedBox(height: 25,),


            // register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Not a member? ",style: TextStyle(color: Theme.of(context).colorScheme.primary),),
                GestureDetector(
                  onTap: onTap,
                  child: Text("Register Now",style: TextStyle(fontWeight: FontWeight.bold,color: Theme.of(context).colorScheme.primary
                  ),),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
