import 'package:flutter/material.dart';
import 'package:storage_gsecl/emp_info_screen.dart';
import 'package:storage_gsecl/models/employee.dart';

class EmpRegForm extends StatefulWidget {
  const EmpRegForm({super.key});

  @override
  State<EmpRegForm> createState() => _EmpRegFormState();
}

class _EmpRegFormState extends State<EmpRegForm> {
  List<String> departments = [
    "HR",
    "IT",
    "Finance",
    "Operations",
  ];

  String? selectedGender = "Male";
  String? selectedDepartment;
  List<String> selectedHobbies = [];

  // Control the form formKey
  var formKey = GlobalKey<FormState>();

  // form fields
  var firstnameController = TextEditingController();
  var lastnameController = TextEditingController();
  var usernameController = TextEditingController();
  var passwordController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var departmentController = TextEditingController(); // select dropdown
  var dateofbirthController = TextEditingController(); // datepicker

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    phoneController.dispose();
    departmentController.dispose();
    dateofbirthController.dispose();
    super.dispose();
  }

  void clearFields(){
    firstnameController.text = "";
    lastnameController.text = "";
    usernameController.text = "";
    passwordController.text = "";
    emailController.text = "";
    phoneController.text = "";
    departmentController.text = "";
    dateofbirthController.text = "";
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Registration Form")),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white30,
          padding: EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height,
          child: Form(
            key: formKey,
            child: Column(
              children: [
                // First Name
                TextFormField(
                  controller: firstnameController,
                  decoration: InputDecoration(
                      labelText: "First Name",
                      hintText: "Please Enter First Name",
                      errorStyle: TextStyle(color: Colors.redAccent)
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "First Name is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                // Last Name
                TextFormField(
                  controller: lastnameController,
                  decoration: InputDecoration(
                      labelText: "Last Name",
                      hintText: "Please Enter Last Name",
                      errorStyle: TextStyle(color: Colors.blueGrey)
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Last Name is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                // Username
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
                // Password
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
                // Email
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
                // Phone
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
                Wrap(
                  spacing: 10,
                  runSpacing: 5,
                  children: [
                    buildRadioButton("Male", "Male"),
                    buildRadioButton("Female", "Female"),
                  ],
                ),
                // Hobbies
                Wrap(
                  spacing: 10,
                  runSpacing: 5,
                  children: [
                    buildCheckbox("Cricket"),
                    buildCheckbox("Football"),
                    buildCheckbox("Hockey"),
                    buildCheckbox("Racing"),
                  ],
                ),
                SizedBox(height: 20),
                // Department
                DropdownButtonFormField<String>(
                  value: selectedDepartment,
                  decoration: InputDecoration(
                    labelText: "Department",
                    border: OutlineInputBorder(),
                  ),
                  items: departments.map((dept) {
                    return DropdownMenuItem(
                      value: dept,
                      child: Text(dept),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedDepartment = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a department";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                // Date of Birth
                TextFormField(
                  controller: dateofbirthController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "Date of Birth",
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );

                    if (pickedDate != null) {
                      setState(() {
                        dateofbirthController.text =
                        "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                      });
                    }
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select Date of Birth";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                // Submit Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          print("Validation Done");

                          Employee emp = Employee(
                            firstName: firstnameController.text,
                            lastName: lastnameController.text,
                            username: usernameController.text,
                            password: passwordController.text,
                            email: emailController.text,
                            phone: phoneController.text,
                            gender: selectedGender ?? "",
                            hobbies: selectedHobbies,
                            department: selectedDepartment ?? "",
                            dob: dateofbirthController.text,
                          );

                          bool? isConfirmed = await showConfirmationDialog(emp);

                          if(isConfirmed == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EmpInfoScreen(employee: emp),
                              ),
                            );
                          }

                          // clearFields();
                          // setState(() {
                          //   selectedGender = "Male";
                          //   selectedDepartment = null;
                          //   selectedHobbies.clear();
                          // });
                        }

                        print("First Name is ${firstnameController.text} !");
                        print("Last Name is ${lastnameController.text} !");
                        print("Username is ${usernameController.text} !");
                        print("Password is ${passwordController.text} !");
                        print("Email is ${emailController.text} !");
                        print("Phone is ${phoneController.text} !");
                        print("Gender is ${selectedGender} !");
                        print("Hobbies are ${selectedHobbies.join(", ")} !");
                        print("Department is $selectedDepartment !");
                        print("Date of Birth is ${dateofbirthController.text} !");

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
      ),
    );
  }

  // Radio Buttons
  Widget buildRadioButton(String title, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: selectedGender,
          onChanged: (val) {
            setState(() {
              selectedGender = val;
            });
          },
        ),
        Text(title),
      ],
    );
  }

  // Checkbox Widget
  Widget buildCheckbox(String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: selectedHobbies.contains(title),
          onChanged: (val) {
            setState(() {
              if (val == true) {
                selectedHobbies.add(title);
              } else {
                selectedHobbies.remove(title);
              }
            });
          },
        ),
        Text(title),
      ],
    );
  }

  Future<bool?> showConfirmationDialog(Employee emp) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Confirm Details"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("First Name: ${emp.firstName}"),
                Text("Last Name: ${emp.lastName}"),
                Text("Username: ${emp.username}"),
                Text("Email: ${emp.email}"),
                Text("Phone: ${emp.phone}"),
                Text("Gender: ${emp.gender}"),
                Text("Hobbies: ${emp.hobbies.join(", ")}"),
                Text("Department: ${emp.department}"),
                Text("DOB: ${emp.dob}"),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false); // Cancel
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true); // Confirm
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }
}
