import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  // Keyword
  // late deklasrasi variabel yang di isi setelahnya
  //const deklasari konstanta
  // super.key digunakan untuk mengakses key dari widget parent
  //  final deklalsari variabel yang tidak bisa diubah
  // @override digunakan untuk mengoverride method dari parent class
  // var digunakan untuk mendeklarasikan variabel yang bisa berubah
  // void digunakan untuk mendeklarasikan method yang tidak mengembalikan nilai
  //
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController, passwordController;

  bool isObscurePassword = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var paddingTop = MediaQuery.of(context).padding.top;
    var paddingBottom = MediaQuery.of(context).padding.bottom;

    debugPrint("Height: $height");
    debugPrint("Width: $width");
    debugPrint("Padding Top: $paddingTop");
    debugPrint("Padding Bottom: $paddingBottom");

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 12.0,
        ),
        child: Column(
          children: [
            SizedBox(height: paddingTop + 20),
            Text(
              "Hi",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                fontFamily: "Poppins",
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Welcomee to Idn-Network",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                fontFamily: "Poppins",
              ),
            ),
            SizedBox(height: 40),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Email",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 40),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Password",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: passwordController,
              obscureText: isObscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isObscurePassword = !isObscurePassword;
                    });
                  },
                  icon: Icon(
                    isObscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(width, 50),
                backgroundColor: Colors.orange,
              ),
              onPressed: () {
                actionLogin();
                // Handle login action
              },
              child: Text(
                "Login",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Don't have an account? ",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Handle navigation to sign up screen
              },
              child: Text(
                "Sign Up With Us",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(
                  Icons.facebook,
                  size: 60,
                ),
                Icon(
                  Icons.apple,
                  size: 60,
                ),
                Icon(
                  Icons.email,
                  size: 60,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void actionLogin() {
    var email = emailController.text.trim();
    var password = passwordController.text.trim();

    debugPrint("Email: $email");
    debugPrint("Password: $password");
  }
}
