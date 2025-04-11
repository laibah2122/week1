import 'package:flutter/material.dart';
import 'package:week_1/homescreen.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 170),
                child: Text(
                  "WELCOME",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 140,left: 21),
                child: Container(
                  width: 360,
                  child: TextFormField(
                    decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                          borderRadius: BorderRadius.circular(5.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                          borderRadius: BorderRadius.circular(5.5),
                        ),
                        prefixIcon: Icon(
                          Icons.email,
                          color: Colors.red,
                        ),
                        hintText: "Email",
                        hintStyle: TextStyle(
                            color: Colors.red,
                            fontSize: 20
                        ),
                        filled: true,
                        fillColor: Colors.red[50]
                    ),
                    maxLines: 1,

                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 40,left: 21),
                child: Container(
                  width: 360,
                  child: TextFormField(
                    decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.teal,
                          ),
                          borderRadius: BorderRadius.circular(5.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.teal,
                          ),
                          borderRadius: BorderRadius.circular(5.5),
                        ),
                        prefixIcon: Icon(
                          Icons.password,
                          color: Colors.teal,
                        ),
                        hintText: "Password",
                        hintStyle: TextStyle(
                            color: Colors.teal,
                            fontSize: 20
                        ),
                        filled: true,
                        fillColor: Colors.teal[50]
                    ),
                    maxLines: 1,
                    obscureText: true,
                  ),
                ),
              ),
              SizedBox(height: 60),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: TextButton(
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.greenAccent,
                          minimumSize: Size(120,70),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          ),
                          elevation: 10,
                          shadowColor: Colors.black
                      ),
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen()));
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                            fontSize: 25,
                            color: Colors.purpleAccent
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: Container(
                      width: 200,
                      height: 60,
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(30)
                      ),
                      child: Center(
                        child: Text(
                          "Forget Password?",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          )
      ),
    );
  }
}



