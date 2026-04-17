import 'package:flutter/material.dart';
import 'package:storage_gsecl/models/employee.dart';

class EmpInfoScreen extends StatelessWidget {
  final Employee employee;

  const EmpInfoScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employee Info")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("First Name: ${employee.firstName}"),
            Text("Last Name: ${employee.lastName}"),
            Text("Username: ${employee.username}"),
            Text("Email: ${employee.email}"),
            Text("Phone: ${employee.phone}"),
            Text("Gender: ${employee.gender}"),
            Text("Hobbies: ${employee.hobbies.join(", ")}"),
            Text("Department: ${employee.department}"),
            Text("DOB: ${employee.dob}"),

          ],
        ),
      ),
    );
  }
}