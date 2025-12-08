import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/cards_screen.dart';
import 'package:smester_one_project/screens/home_screen.dart';
import 'package:smester_one_project/screens/login_screen.dart';
import 'package:smester_one_project/screens/report_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              "الملف الشخصي",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            automaticallyImplyLeading: false,
          ),

          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xFF00897B),
                        child: Text(
                          "ز",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "الزبير السويدي",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "رقم العميل: 245893",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "البيانات الشخصية",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),

                      Row(
                        children: [
                          Icon(Icons.person, color: Colors.teal),
                          SizedBox(width: 10),
                          Text("الزبير  السويدي", style: TextStyle(
                              fontSize: 15)),
                        ],
                      ),
                      Divider(height: 20),

                      Row(
                        children: [
                          Icon(Icons.phone, color: Colors.teal),
                          SizedBox(width: 10),
                          Text("77777777", style: TextStyle(fontSize: 15)),
                        ],
                      ),
                      Divider(height: 20),

                      Row(
                        children: [
                          Icon(Icons.email, color: Colors.teal),
                          SizedBox(width: 10),
                          Text("z123@gmail.com", style: TextStyle(
                              fontSize: 15)),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الأمان",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.lock, color: Colors.teal),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text("تغيير كلمة المرور",
                                style: TextStyle(fontSize: 15)),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),

                      SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.fingerprint, color: Colors.teal),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "تسجيل الدخول بالبصمة",
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                          Switch(
                            value: true,
                            onChanged: (val) {},
                            activeColor: Colors.teal,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "إعدادات التطبيق",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.language, color: Colors.teal),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                                "اللغة", style: TextStyle(fontSize: 15)),
                          ),
                          Text("العربية",
                              style: TextStyle(color: Colors.grey)),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),

                      SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.notifications, color: Colors.teal),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "إشعارات المعاملات",
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                          Switch(
                            value: true,
                            onChanged: (v) {},
                            activeColor: Colors.teal,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الدعم والمساعدة",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),

                      Row(
                        children: [
                          Icon(Icons.phone_in_talk, color: Colors.teal),
                          SizedBox(width: 10),
                          Text("تواصل معنا", style: TextStyle(fontSize: 15)),
                        ],
                      ),
                      SizedBox(height: 16),

                      Row(
                        children: [
                          Icon(Icons.help_outline, color: Colors.teal),
                          SizedBox(width: 10),
                          Text("الأسئلة الشائعة", style: TextStyle(
                              fontSize: 15)),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),


                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.red[400],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        "تسجيل الخروج",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 25),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color:  Color(0xFF00897B),
              borderRadius:  BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset:  Offset(0, -3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius:  BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
              child: BottomNavigationBar(
                backgroundColor:  Color(0xFF00897B),
                elevation: 0,
                currentIndex: 3,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.white70,
                showUnselectedLabels: false,
                onTap: (index) {
                  switch (index) {
                    case 0:
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                      break;
                    case 1:
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> CardsScreen()));
                      break;
                    case 2:
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> ReportsScreen()));
                      break;
                    case 3:
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> ProfileScreen()));
                      break;
                  }
                },
                items:  [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    label: "الرئيسية",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.credit_card),
                    label: "البطاقات",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.bar_chart),
                    label: "التقارير",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    label: "حسابي",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}