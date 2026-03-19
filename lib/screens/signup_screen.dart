import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mark20/screens/demo.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  var name1 = "";
  var name2 = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E213E),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Data submissions",
                style: TextStyle(fontSize: 39),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the text';
                  }
                  return null;
                },
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.white
                ),
                decoration: InputDecoration(
                  labelText: "Enter Name",
                  labelStyle: TextStyle(
                      fontSize: 22,
                      color: Colors.white
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.person,size: 22,),
                  contentPadding: EdgeInsets.all(10),
                ),

              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the text';
                  }
                  return null;
                },
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.white
                ),
                decoration: InputDecoration(
                  labelText: "Enter Email",
                  labelStyle: TextStyle(
                      fontSize: 22,
                      color: Colors.white
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.person,size: 22,),
                  contentPadding: EdgeInsets.all(10),
                ),

              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: _passwordController,
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.white
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the text';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Enter password",
                  labelStyle: TextStyle(
                      fontSize: 22,
                      color: Colors.white
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.email,size: 22,),
                  contentPadding: EdgeInsets.all(10),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 3,
                  shadowColor: Colors.black,
                ),
                onPressed: () {
                  saveData();
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Demos(title: "title")));
                },
                child: Text(
                  "Click",
                  style: TextStyle(fontSize: 22),
                ),
              ),
              Text(
                "Record added to: ${name1}",
                style: TextStyle(
                  fontSize: 33,
                  color: Colors.blueAccent,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
  saveData() async {
    final CollectionReference todoList = FirebaseFirestore.instance.collection('todo',);

    await todoList.add({
      "email": _emailController.text,
      "name": _nameController.text,
      "password": _passwordController.text,
    });
    print("Record Added: ${todoList.id}");
    setState(() {
      name1 = todoList.id;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Data saved to Firebase!"),
        backgroundColor: Colors.green,
      ),
    );
  }
}
