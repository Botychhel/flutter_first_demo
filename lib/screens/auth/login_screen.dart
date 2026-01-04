import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key : _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Welcome",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 28),),
                Text('''Enjoy your food with us''',style: TextStyle(color: Colors.grey),),
                SizedBox(
                  height: 30,
                ),
                TextFormField(
                  controller: emailController,

                  decoration: InputDecoration(
                    label: Text("Email"),
                    hintText: 'Enter your Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),

                    )
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return "Please enter your email";

                    }
                  },

                ),
                SizedBox(
                  height: 20,

                ),
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                      label: Text("Password"),
                      hintText: 'Enter your Password',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                      )
                  ),
                  validator: (value){
                    if(value ==  null || value.isEmpty){
                      return "Enter your password";
                    }
                  },

                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){},child:
                      Text("Forget Password?"),),

                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: TextButton(onPressed: (){
                          if(_formKey.currentState!.validate()){
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Login Successful')),
                            );

                          }


                        },
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                                Colors.green,
                            ),
                            foregroundColor: WidgetStatePropertyAll(Colors.white)
                          ),
                        child: Text("Signin".toUpperCase()),),
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't Have any account?"),
                    TextButton(onPressed: (){},
                    child: Text("Create New account"),)
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
