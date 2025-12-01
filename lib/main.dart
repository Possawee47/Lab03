import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Login Page"),
          leading: Icon(Icons.menu),
          foregroundColor: Color.fromARGB(255, 255, 255, 255),
          backgroundColor: const Color.fromARGB(255, 6, 14, 136),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: Color.fromARGB(255, 185, 96, 96),
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image on top of the login form
              Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQfJ-AnLqs6_r3SFR9q_8BKMMYvh-iCMns6hw&s',
                width: 100,
                height: 100,
              ),
              SizedBox(height: 40), // Spacer between the image and the form

              // Username field
              TextField(
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 20), // Spacer between fields

              // Password field
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 20), // Spacer between fields

              // Login button
              ElevatedButton(
                onPressed: () {
                  // Implement login logic here
                  print("Login clicked");
                },
                child: Text("Login"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                  textStyle: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
