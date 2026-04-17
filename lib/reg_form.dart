import 'package:flutter/material.dart';

class RegForm extends StatefulWidget {
  const RegForm({super.key});

  @override
  State<RegForm> createState() => _RegFormState();
}

class _RegFormState extends State<RegForm> {
  // Control the form formKey
  var formKey = GlobalKey<FormState>();

  // form fields
  var usernameController = TextEditingController();
  var passwordController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void clearFields(){
    usernameController.text = "";
    passwordController.text = "";
    emailController.text = "";
    phoneController.text = "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registration Form")),
      body: Container(
        color: Colors.lightGreenAccent,
        padding: EdgeInsets.all(10),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  hintText: "Please Enter Username",
                  errorStyle: TextStyle(color: Colors.yellowAccent)
                ),
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return "Username is required";
                  }
                  if(value.length <= 8){
                    return "Minimum length for the username is 8 character";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: passwordController,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  hintText: "Please Enter Password",
                  errorStyle: TextStyle(color: Colors.redAccent, fontSize: 20),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is Required";
                  }
                  if(value.length <= 8 || value.length >= 16){
                    return "Password length must be > 8 and < 16";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "Please Enter Email",
                  errorStyle: TextStyle(color: Colors.redAccent, fontSize: 20),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is Required";
                  }
                  // Email regex
                  final emailRegex = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );

                  if (!emailRegex.hasMatch(value)) {
                    return "Enter a valid email";
                  }

                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Phone",
                  hintText: "Please Enter Phone Number",
                  errorStyle: TextStyle(color: Colors.redAccent, fontSize: 20),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Phone is Required";
                  }

                  final phoneRegex = RegExp(r'^[6-9]\d{9}$');

                  if (!phoneRegex.hasMatch(value)) {
                    return "Enter a valid 10-digit mobile number";
                  }

                  return null;
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        print("Validation Done");
                        clearFields();
                      }

                      print("Username is ${usernameController.text} !");
                      print("Password is ${passwordController.text} !");
                      print("Email is ${emailController.text} !");
                      print("Phone is ${phoneController.text} !");
                    },
                    child: Text("Submit"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      formKey.currentState!.reset();
                    },
                    child: Text("Reset"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
