import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FirstScreen());
  }
}

class FirstScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController PasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/Instagram.png", color: Colors.black),
            SizedBox(height: 20),
            SizedBox(
              width: 300,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 300,
              child: TextField(
                controller: PasswordController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  print(PasswordController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Secondscreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text("Log in", style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(height: 10),
            Text("Forget Password", style: TextStyle(color: Colors.black)),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: Container(
        height: 45,
        width: 300,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: Text("Create new Account")),
      ),
    );
  }
}

class Secondscreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text:
                  "Find Your Account\nEnter your email addresh or username",
                ),
                TextSpan(
                  text: "\ncan't reset your password",
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 40),
            child: SizedBox(
              width: 300,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Emil addresh or username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 15,),
          Padding(

            padding: const EdgeInsets.only(left: 45),
            child: Text("You may receive WhatsApp and SMS notifications from\nus for security and login purposes.",style:TextStyle(fontSize: 11.5)),

          ),
          SizedBox(height:20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 50,),

              SizedBox(width: 300,
                  child:ElevatedButton(
                      onPressed:(){
                        print(emailController.text.toString());
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor:Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius:BorderRadius.circular(8),
                          )
                      ),
                      child:Text("Next",style:TextStyle(color:Colors.white))
                  )
              ),
            ],
          )
        ],
      ),
    );
  }
}