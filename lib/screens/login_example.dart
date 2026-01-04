
import 'package:flutter/material.dart';

class LoginExample extends StatelessWidget {
   LoginExample({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Text("Login",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                Text("Login your account",style: TextStyle(fontSize: 20),),
                SizedBox(
                  height: 20,
                ),

                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    label: Text("Email"),
                    hintText: "Enter Your Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return "Please Enter your Email";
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
                      hintText: "Enter Your Password",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                      )
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty) {
                      return " Please Enter Your Password";
                    }
                  },
                ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: (){
                      },child: Text("Forgot your password"),)
                    ],
                  ),
                Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: TextButton(onPressed: (){
                            if(_formKey.currentState!.validate()){
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Login Succesfull")),
                              );
                            }
                          },
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.green
                              ),
                              foregroundColor: WidgetStatePropertyAll(Colors.white)
                            ),
                            child: Text("Login"),
                          ),
                        ),
                      )
                    ],
                  ),

              ],
            ),

          ),
        ),
      ),
    );
  }
}

