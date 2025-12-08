import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/home_screen.dart';
import '../app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login(BuildContext context) {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email == 'z123@gmail.com' && password == '123') {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
          content: Text('البريد الإلكتروني أو كلمة المرور غير صحيحة'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[700],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
               SizedBox(height: 70),


              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
                  CircleAvatar(
                    backgroundImage: Image.asset('images/logo.jpg' ).image,
                    radius: 60,
                  ),

                  Text(
                    "مرحبا بعودتك ",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                    ),
                  ),
                  Text(
                    "سجل دخولك لمتابعة إدارة حسابك البنكي",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

               SizedBox(height: 75),


              Container(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.65,
                ),
                decoration:  BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                padding:
                 EdgeInsets.symmetric(horizontal: 14, vertical: 35),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      'البريد الإلكتروني أو رقم الجوال',
                      textAlign: TextAlign.start,
                    ),
                     SizedBox(height: 5),

                    // حقل الإيميل
                    TextField(
                      controller: _emailController,
                      textAlign: TextAlign.end,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: 'example@mail.com',
                        prefixIcon:  Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding:  EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:  BorderSide(color: Colors.teal),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:  BorderSide(color: Colors.grey),
                        ),
                        focusedBorder:  OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                          borderSide: BorderSide(
                            color: Color(0xFF00897B),
                            width: 1.4,
                          ),
                        ),
                      ),
                    ),

                     SizedBox(height: 16),

                     Text(
                      'كلمة المرور',
                      textAlign: TextAlign.right,
                    ),
                     SizedBox(height: 5),

                    // حقل كلمة المرور
                    TextField(
                      controller: _passwordController,
                      textAlign: TextAlign.end,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon:  Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () {},
                          icon:  Icon(Icons.visibility_outlined),
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding:  EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:  BorderSide(color: Colors.teal),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:  BorderSide(color: Colors.grey),
                        ),
                        focusedBorder:  OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                          borderSide: BorderSide(
                            color: Color(0xFF00897B),
                            width: 1.4,
                          ),
                        ),
                      ),
                    ),

                     SizedBox(height: 12),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {},
                        child:  Text(
                          'نسيت كلمة المرور؟',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xFF00897B),
                          ),
                        ),
                      ),
                    ),

                     SizedBox(height: 8),


                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _login(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  Color(0xFF00897B),
                          padding:  EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child:  Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                     SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:  [
                        SizedBox(
                          width: 150,
                          height: 0.5,
                          child: ColoredBox(color: Color(0xFF00897B)),
                        ),
                        Text("أو"),
                        SizedBox(
                          width: 150,
                          height: 0.5,
                          child: ColoredBox(color: Color(0xFF00897B)),
                        ),
                      ],
                    ),

                     SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          padding:  EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ).borderRadius,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             Text(
                              'سجل الدخول باستخدام Google',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF00796B),
                              ),
                            ),
                             SizedBox(width: 10),
                            Image.asset(
                              'images/google.png',
                              width: 20,
                            ),
                          ],
                        ),
                      ),
                    ),

                     SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         Text(
                          'ما عندك حساب؟',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextButton(
                          onPressed: () {},
                          child:  Text(
                            'إنشاء حساب جديد',
                            style: TextStyle(
                              color: Color(0xFF00897B),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
