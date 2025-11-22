import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FirstScreen());
  }
}

class FirstScreen extends StatelessWidget {
  FirstScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/Instagram.png",
              color: Colors.black,
              height: 80,
            ),

            const SizedBox(height: 20),

            // Email Field
            SizedBox(
              width: 300,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Password Field
            SizedBox(
              width: 300,
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Login Button
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text);
                  print(passwordController.text);

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SecondScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Log in",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Forgot Password?",
              style: TextStyle(color: Colors.black),
            ),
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
        child: const Center(
          child: Text("Create New Account", style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  SecondScreen({super.key});

  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Find Your Account")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black, fontSize: 16),
                children: [
                  TextSpan(
                    text:
                        "Find Your Account\nEnter your email address or username",
                  ),
                  TextSpan(
                    text: "\nCan't reset your password?",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email address or username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "You may receive WhatsApp and SMS notifications from us for security and login purposes.",
              style: TextStyle(fontSize: 12),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Thirdscreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Next",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Thirdscreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "What's your mobile number",
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),

          SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "Enter the mobile number on which you can be\n"
              "contacted. No one will see this on your profile.",
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              width: 350,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Mobile number",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "You may receive WhatsApp and SMS notifications\n"
              "for security and login purposes.",
              style: TextStyle(fontSize: 13),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 40,
              width: 360,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FourScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(right: 0),
            child: Center(
              child: Container(
                height: 45,
                width: 360,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text(
                    "Create New Account",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FourScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          Padding(
            padding: const EdgeInsets.only(right: 80),
            child: Text(
              "What’s your email address?",
              style: TextStyle(fontSize: 20),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 23),
            child: Text(
              "Enter the email address on which you can be\n"
              "contacted. No one will see this on your profile.",
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              width: 350,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email addresh",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: SizedBox(
              width: 350,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FiveScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Center(
                  child: Text(
                    "Sign up with Mobile Number",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 430),
          Text(
            "I already have an account",
            style: TextStyle(fontSize: 20, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}

class FiveScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 150),
            child: Text("Create a password", style: TextStyle(fontSize: 20)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 0),
            child: Text(
              "Create a password with at least 6 letters or\n"
              "numbers. It should be something that others can’t\n"
              "guess.",
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              width: 350,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: SizedBox(
              height: 45,
              width: 350,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SixScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          SizedBox(height: 470),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "I already have an account",
              style: TextStyle(fontSize: 20, color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }
}

class SixScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 145),
            child: Text(
              "Save your login info?",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Text(
            "We’ll save the login info for your new account, \n"
            "you won’t need to enter it the next time you log in",
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SevenScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Center(child: Text("Not now")),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SevenScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 100),
            child: Text(
              "What’s your date of birth?",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "Use your own date of birth, even if this account is\n"
              "for a business, a pet or something else, No one will\n"
              "see this unless you choose to share it. Why do I\n"
              "need to provide my date of birth?",
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Birthday",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 48,
              width: 350,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EightScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(36),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EightScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 160),
            child: Text("Create a username", style: TextStyle(fontSize: 18)),
          ),
          Text(
            "Add a username or use our suggestion. You can \n"
            "change this at any time.",
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 45,
              width: 350,
              child: ElevatedButton(
                onPressed: () {
                  print(emailController.text.toString());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NineScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                child: Text("Next", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NineScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text(
            "Agree to Instagram’s terms and policies",
            style: TextStyle(fontSize: 18),
          ),
          Text(
            "People who use our service may have uploaded your contact information\n"
            "to Instagram.",
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}
