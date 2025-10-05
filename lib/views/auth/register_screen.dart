import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media_app/controllers/auth_provider.dart';
import 'package:social_media_app/views/auth/login_screen.dart';
import 'package:social_media_app/views/auth/register_screen.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ValueNotifier<bool> _obscurePassword = ValueNotifier(true);
  String? username;
  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027), // Deep blue-black
              Color(0xFF203A43), // Navy blue
              Color(0xFF2c5364), // Blue-gray
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Register Now",
                        style: TextStyle(
                          color: Colors.blue[200],
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Username",
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Enter your username",
                          hintStyle: TextStyle(color: Colors.blue[300]),
                          filled: true,
                          fillColor: Colors.blueGrey[900]?.withOpacity(0.8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(Icons.email, color: Colors.blueAccent[100]),
                        ),
                        validator: (value) {
                          return value!.isEmpty ? "Enter your username" : null;
                        },
                        onSaved: (value) {
                          username = value.toString();
                        },
                      ),
                      const SizedBox(height: 15),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Email",
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Enter your email",
                          hintStyle: TextStyle(color: Colors.blue[300]),
                          filled: true,
                          fillColor: Colors.blueGrey[900]?.withOpacity(0.8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(Icons.email, color: Colors.blueAccent[100]),
                        ),
                        validator: (value) {
                          return value!.isEmpty ? "Enter your email" : null;
                        },
                        onSaved: (value) {
                          email = value.toString();
                        },
                      ),
                      const SizedBox(height: 15),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Password",
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ValueListenableBuilder<bool>(
                        valueListenable: _obscurePassword,
                        builder: (context, value, _) {
                          return TextFormField(
                            obscureText: value,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: "Enter your password",
                              hintStyle: TextStyle(color: Colors.blue[300]),
                              filled: true,
                              fillColor: Colors.blueGrey[900]?.withOpacity(0.8),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon:
                              Icon(Icons.lock, color: Colors.blueAccent[100]),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  value ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.blueAccent[100],
                                ),
                                onPressed: () =>
                                _obscurePassword.value = !_obscurePassword.value,
                              ),
                            ),
                            validator: (value) {
                              return value!.isEmpty ? "Enter your password" : null;
                            },
                            onSaved: (value) {
                              password = value.toString();
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: Consumer<Authprovider>(
                          builder: (context, authProvider, child) {
                            return authProvider.isLoading ? const Center(
                              child: const CircularProgressIndicator(),
                            ) : ElevatedButton(
                              onPressed: () async{
                                // Handle login
                                if (_formKey.currentState!.validate()){
                                  _formKey.currentState?.save();
                                  authProvider.registerUser(username, email, password).then((result){
                                    if(result == true) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: const Text(
                                            "Registration Successfull, Please login to your account",
                                          ),
                                          duration: const Duration(
                                            seconds: 3,
                                          ), // Duration the Snackbar stays visible
                                          action: SnackBarAction(
                                            label: "Okay",
                                            onPressed: () {},
                                          ), // SnackBarAction
                                        ), // SnackBar
                                      );

                                    }
                                  });
                                  return;
                                }
                                else{
                                  print("enter details");
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                backgroundColor: Colors.blue[800],
                                shadowColor: Colors.lightBlue.withOpacity(0.5),
                                elevation: 8,
                              ),
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.1,
                                  fontSize: 16,
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account?",
                            style: TextStyle(color: Colors.blue[100], fontSize: 15),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            },
                            child: Text(
                              " Login.",
                              style: TextStyle(
                                color: Colors.blueAccent[200],
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
