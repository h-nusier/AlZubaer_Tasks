import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/profile_screen.dart';
import 'package:smester_one_project/screens/report_screen.dart';

import '../app_routes.dart';
import 'cards_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static List<Map<String, dynamic>> transactions = [
    {
      "icon": Icons.shopping_cart,
      "title": "شراء من سوبرماركت",
      "amount": -82520,
    },
    {
      "icon": Icons.attach_money,
      "title": "إيداع رصيد",
      "amount": 150000,
    },
    {
      "icon": Icons.send,
      "title": "تحويل إلى أحمد",
      "amount": -20000,
    },
    {
      "icon": Icons.phone_android,
      "title": "شحن هاتف",
      "amount": -3500,
    },
    {
      "icon": Icons.card_giftcard,
      "title": "مكافأة نقاط",
      "amount": 25000,
    },
  ];

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            centerTitle: false,
            title: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor:  Color(0xFF00897B),
                  child:  Text(
                    'ز',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                 SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(
                      'مرحبا، الزبير',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'مرحباً بعودتك 👋',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              IconButton(
                icon:  Icon(Icons.notifications_none, ),
                onPressed: () {},
              ),
              IconButton(
                icon:  Icon(Icons.menu,  ),
                onPressed: () {},
              ),
               SizedBox(width: 8),
            ],
          ),

          body: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: SizedBox(
                    height: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          bottom: 45,
                          child: Container(
                            width: 310,
                            height: 170,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                             color:Colors.lightGreen[400],
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 30,
                          child: Container(
                            width: 315,
                            height: 175,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.blue[700],
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 15,
                          child: Container(
                            width: 320,
                            height: 175,
                            padding:  EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.18),
                                  blurRadius: 14,
                                  offset:  Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: Column(

                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Image.asset("images/ben.png"),
                                      Text("بنك بندول للتموميل الاصغر الاسلامي \n Bin Dowal Islamic Microfinance Bank" , style: TextStyle(fontWeight: FontWeight.bold ,fontSize: 11, color: Colors.blue[900]),)
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset("images/sim-card.png" , width: 30,),
                                      Image.asset("images/money.png" , width: 50,),
                                    ],
                                  ),

                                   Text(
                                    '4258 ****  ****  8273',
                                    style: TextStyle(
                                      letterSpacing: 2,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  Text(
                                    'AlZubaer AlSwaedy',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'exp: 12/27',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                ),

                    Center(
            child: Container(
              width: 310,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children:  [
                      Icon(Icons.account_balance_wallet_outlined,
                          color: Color(0xFF00897B), size: 26),
                      SizedBox(width: 8),
                      Text(
                        "رصيدك الحالي",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00796B),
                        ),
                      ),
                    ],
                  ),

                   Text(
                    "520,320 ريال يمني",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
                    ),
                 SizedBox(height: 15),
                Divider(),
                 SizedBox(height: 15),

                SizedBox(
                  height: 190,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding:  EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              _buildSquareAction(Icons.send, "تحويل"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.receipt_long, "فواتير"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.list_alt, "معاملات"),
                            ],
                          ),
                           SizedBox(height: 20),
                          Row(
                            children: [
                              _buildSquareAction(Icons.credit_card, "إضافة بطاقة"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.money, "سحب"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.savings, "إيداع"),
                            ],
                          ),
                        ],
                      ),

                       SizedBox(width: 20),
                      Column(
                        children: [
                          Row(
                            children: [
                              _buildSquareAction(Icons.description, "كشف حساب"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.public, "دولي"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.check_circle, "تفعيل"),
                            ],
                          ),
                           SizedBox(height: 20),
                          Row(
                            children: [
                              _buildSquareAction(Icons.favorite, "تبرعات"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.schedule, "جدولة"),
                               SizedBox(width: 12),
                              _buildSquareAction(Icons.credit_score, "افتراضية"),
                            ],
                          ),
                        ],
                      ),

                    ],
                  ),
                ),

                 SizedBox(height: 15),
                Divider(),
                 SizedBox(height: 15),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:  [
                      Text(
                        "آخر الأنشطة",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "عرض الكل",
                        style: TextStyle(
                          color: Color(0xFF00897B),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                ),

                 SizedBox(height: 10),

                ListView.builder(
                  shrinkWrap: true,
                  physics:  NeverScrollableScrollPhysics(),
                  itemCount: HomeScreen.transactions.length,
                  itemBuilder: (context, index) {
                    final item = HomeScreen.transactions[index];
                    final int amount = item["amount"];
                    final bool isPositive = amount > 0;

                    return Container(
                      margin:  EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      padding:  EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color:  Color(0xFFE0F2F1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              item["icon"],
                              color:  Color(0xFF00897B),
                              size: 26,
                            ),
                          ),
                           SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item["title"],
                              style:  TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            "${isPositive ? '+' : ''}${amount} ر.ي",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isPositive ? Colors.green : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )


              ],
            ),
          ),

            bottomNavigationBar: Container(
        decoration: BoxDecoration(
        color: Color(0xFF00897B),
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
            backgroundColor: Color(0xFF00897B),
            elevation: 0,
            currentIndex: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.teal[200],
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
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.credit_card),
                label: 'البطاقات',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart),
                label: 'التقارير',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'حسابي',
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

Widget _buildSquareAction(IconData icon, String label) {
  return Container(
    width: 100,
    height: 80,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 32,
          color: Color(0xFF00897B),
        ),
         SizedBox(height: 8),
        Text(
          label,
          style:  TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

