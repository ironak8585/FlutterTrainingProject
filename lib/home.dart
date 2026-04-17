import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();

}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GSECL Storage App"),
      ),
      body: Container(
        color: Colors.blueGrey,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.width,
        padding: EdgeInsets.only(top: 15, left: 10),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20,),
              Text("Hello Hi", style: Theme.of(context).textTheme.headlineLarge,),
              SizedBox(height: 20,),
              Text("How are you !"),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){},
                  child: Text("Button !", style: Theme.of(context).textTheme.headlineLarge)),
              SizedBox(height: 20,),
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter Username", labelText: "Username"
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){}, child:
                Text("Test Button", style: TextStyle(fontSize: 25),)
              )
            ],
          ),
        ),
      ),
    );
  }

}