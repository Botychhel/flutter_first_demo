import 'package:flutter/material.dart';

class FormScreens extends StatelessWidget {
  FormScreens({super.key});

  final emailController = TextEditingController(text: "Admin");
  final passwordController = TextEditingController(text: "botychhel");
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 28),),
              Text("Enjoy your food with us"),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  label: Text("Email"),
                  hintText: 'Enter Your Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return "Enter Your Password";
                  }
                },
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                obscureText: true,
                controller: passwordController,

                decoration: InputDecoration(

                    label: Text("Password"),

                    hintText: 'Enter Your Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    )
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: (){},
                  child: Text("Forget your Password"),),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue),
                        foregroundColor: WidgetStatePropertyAll(Colors.white)
                      ),
                      onPressed: (){
                       final email = emailController.text;
                       final password = passwordController.text;
                       print("email $email");
                       print("password $password");
                      },
                      child: Text("Sign in".toUpperCase()),),
                  )
                ],
              )

            ],
          ),
        ),

    );
  }
}
