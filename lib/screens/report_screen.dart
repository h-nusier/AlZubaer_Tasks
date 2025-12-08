import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/cards_screen.dart';
import 'package:smester_one_project/screens/profile_screen.dart';
import '../app_routes.dart';
import 'home_screen.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final List<Map<String, dynamic>> _transactions = [
    {
      "icon": Icons.shopping_cart,
      "title": "شراء من سوبرماركت",
      "amount": -82520,
      "date": "اليوم - 10:30 ص",
    },
    {
      "icon": Icons.attach_money,
      "title": "إيداع رصيد",
      "amount": 150000,
      "date": "اليوم - 09:15 ص",
    },
    {
      "icon": Icons.send,
      "title": "تحويل إلى أحمد",
      "amount": -20000,
      "date": "أمس - 08:00 م",
    },
    {
      "icon": Icons.phone_android,
      "title": "شحن هاتف",
      "amount": -3500,
      "date": "أمس - 03:45 م",
    },
    {
      "icon": Icons.card_giftcard,
      "title": "مكافأة نقاط",
      "amount": 25000,
      "date": "هذا الأسبوع",
    },
    {
      "icon": Icons.restaurant,
      "title": "مطعم وكوفي",
      "amount": -12000,
      "date": "هذا الأسبوع",
    },
    {
      "icon": Icons.local_gas_station,
      "title": "محطة وقود",
      "amount": -9000,
      "date": "هذا الشهر",
    },
  ];

  String _selectedType = "الكل";
  int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    final filtered = _transactions.where((tx) {
      if (_selectedType == "الوارد") return tx["amount"] > 0;
      if (_selectedType == "الصادر") return tx["amount"] < 0;
      return true;
    }).toList();

    final totalIn = _transactions
        .where((tx) => tx["amount"] > 0)
        .fold<num>(0, (sum, tx) => sum + tx["amount"] as int);

    final totalOut = _transactions
        .where((tx) => tx["amount"] < 0)
        .fold<num>(0, (sum, tx) => sum + tx["amount"] as int);


    final net = totalIn + totalOut;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title:  Text(
              "التقارير والمعاملات",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black,
              ),
            ),
            actions: [
              IconButton(
                icon:  Icon(Icons.search, color: Color(0xFF00897B)),
                onPressed: () {},
              ),
              IconButton(
                icon:  Icon(Icons.filter_list, color: Color(0xFF00897B)),
                onPressed: () {},
              ),
            ],
          ),

          body: Padding(
            padding:  EdgeInsets.all(16.0),
            child: Column(
              children: [

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding:  EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.06),
                              blurRadius: 8,
                              offset:  Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(Icons.arrow_downward,
                                  color: Colors.green[800]),
                            ),
                             SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text("إجمالي الوارد",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54)),
                                Text(
                                  "$totalIn ر.ي",
                                  style:  TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),

                     SizedBox(width: 12),

                    Expanded(
                      child: Container(
                        padding:  EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.06),
                              blurRadius: 8,
                              offset:  Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.red[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child:
                              Icon(Icons.arrow_upward, color: Colors.red),
                            ),
                             SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text("إجمالي الصادر",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54)),
                                Text(
                                  "${totalOut.abs()} ر.ي",
                                  style:  TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                 SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12.withOpacity(0.06),
                        blurRadius: 8,
                        offset:  Offset(0, 3),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color:  Color(0xFF00897B).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:  Icon(Icons.bar_chart,
                            color: Color(0xFF00897B)),
                      ),
                       SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text("صافي الحركة",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.black54)),
                          Text(
                            "$net ر.ي",
                            style:  TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                 SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text(
                      "سجل المعاملات",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    Row(
                      children: [

                        GestureDetector(
                          onTap: () => setState(() => _selectedType = "الكل"),
                          child: Container(
                            padding:  EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _selectedType == "الكل"
                                  ?  Color(0xFF00897B)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: _selectedType == "الكل"
                                      ?  Color(0xFF00897B)
                                      : Colors.grey.shade300),
                            ),
                            child: Text(
                              "الكل",
                              style: TextStyle(
                                color: _selectedType == "الكل"
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),

                         SizedBox(width: 8),


                        GestureDetector(
                          onTap: () => setState(() => _selectedType = "الوارد"),
                          child: Container(
                            padding:  EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _selectedType == "الوارد"
                                  ?  Color(0xFF00897B)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: _selectedType == "الوارد"
                                      ?  Color(0xFF00897B)
                                      : Colors.grey.shade300),
                            ),
                            child: Text(
                              "الوارد",
                              style: TextStyle(
                                color: _selectedType == "الوارد"
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),

                         SizedBox(width: 8),

                        GestureDetector(
                          onTap: () => setState(() => _selectedType = "الصادر"),
                          child: Container(
                            padding:  EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _selectedType == "الصادر"
                                  ?  Color(0xFF00897B)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: _selectedType == "الصادر"
                                      ?  Color(0xFF00897B)
                                      : Colors.grey.shade300),
                            ),
                            child: Text(
                              "الصادر",
                              style: TextStyle(
                                color: _selectedType == "الصادر"
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                 SizedBox(height: 16),

                Expanded(
                  child: ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (context, index) =>
                     SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      bool isPositive = item["amount"] > 0;

                      return Container(
                        padding:  EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.06),
                              blurRadius: 6,
                              offset:  Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color:  Color(0xFFE0F2F1),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                item["icon"],
                                color:  Color(0xFF00897B),
                                size: 26,
                              ),
                            ),
                             SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["title"],
                                    style:  TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                   SizedBox(height: 4),
                                  Text(
                                    item["date"],
                                    style: TextStyle(
                                        color: Colors.grey[600], fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "${isPositive ? '+' : ''}${item["amount"]} ر.ي",
                              style: TextStyle(
                                color: isPositive ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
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
                currentIndex: _currentIndex,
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
