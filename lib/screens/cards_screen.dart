import 'package:flutter/material.dart';
import 'package:smester_one_project/screens/home_screen.dart';
import 'package:smester_one_project/screens/profile_screen.dart';
import 'package:smester_one_project/screens/report_screen.dart';


class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});
  static List<Map<String, dynamic>> smallCards = [
    {
      "color": Colors.teal,
      "bg": Colors.white,
      "title": "بطاقة نور للشراء",
      "last4": "8273",
      "status": "مفعلة",
      "isActive": true,
    },
    {
      "color": Colors.blueGrey,
      "bg": Colors.white,
      "title": "بطاقة أونلاين",
      "last4": "5129",
      "status": "موقوفة مؤقتاً",
      "isActive": false,
    },
    {
      "color": Colors.amber,
      "bg": Colors.white,
      "title": "بطاقة السفر",
      "last4": "9912",
      "status": "مفعلة",
      "isActive": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: false,
            automaticallyImplyLeading: false,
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
                      'بطاقاتي',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'إدارة بطاقاتك البنكية',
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
                icon:  Icon(Icons.notifications_none),
                onPressed: () {},
              ),
              IconButton(
                icon:  Icon(Icons.menu),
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
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        Container(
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
                        SizedBox(width: 25,),
                        Container(
                          width: 320,
                          height: 170,
                          padding:  EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue[700],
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
                                    Image.asset("images/buseri.png"),
                                    Text("بنك البسيري \n Al-Busairi Bank " , style: TextStyle(fontWeight: FontWeight.bold ,fontSize: 11, color: Colors.white),)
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
                                  '6521 ****  ****  7891',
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
                                  'exp: 11/28',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[300],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 25,),
                        Container(
                          width: 320,
                          height: 175,
                          padding:  EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.lightGreen[400],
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
                                    Image.asset("images/qatebi.png"),
                                    Text("بنك القطيبي للتموميل الاصغر الاسلامي \n Al-Qutaibi Islamic Bank for Microfinance" , style: TextStyle(fontWeight: FontWeight.bold ,fontSize: 11, color: Colors.white),)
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
                                  'exp: 2/29',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[200],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                 SizedBox(height: 15),
                 Divider(),
                 SizedBox(height: 15),

                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children:  [
                          Text(
                            "إدارة البطاقة",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "إعدادات متقدمة",
                            style: TextStyle(
                              color: Color(0xFF00897B),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildCardAction(
                            Icons.lock_outline,
                            "إيقاف مؤقت",
                          ),
                          _buildCardAction(
                            Icons.password,
                            "تغيير الرقم السري",
                          ),
                          _buildCardAction(
                            Icons.credit_card_off_outlined,
                            "إلغاء البطاقة",
                          ),
                          _buildCardAction(
                            Icons.credit_card,
                            "طلب بطاقة بديلة",
                          ),
                        ],
                      ),

                    ],
                  ),
                ),

                 SizedBox(height: 20),
                 Divider(),
                 SizedBox(height: 10),

                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:  [
                      Text(
                        "بطاقات أخرى",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "إدارة الكل",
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
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: smallCards.length,
                  itemBuilder: (context, index) {
                    final item = smallCards[index];

                    return _buildSmallCardItem(
                      color: item["bg"],
                      title: item["title"],
                      last4: item["last4"],
                      status: item["status"],
                      isActive: item["isActive"],
                    );
                  },
                ),
                 SizedBox(height: 20),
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
                currentIndex: 1,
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


Widget _buildCardAction(IconData icon, String label) {
  return Container(
    width: 85,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 8,
          offset:  Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 22,
          color:  Color(0xFF00897B),
        ),
         SizedBox(height: 8),
        Text(
          label,
          style:  TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}


Widget _buildSmallCardItem({
  required Color color,
  required String title,
  required String last4,
  required String status,
  required bool isActive,
}) {
  return Container(
    margin:  EdgeInsets.symmetric(horizontal: 16, vertical: 5),
    padding:  EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset:  Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child:  Icon(
            Icons.credit_card,
            color: Colors.white,
          ),
        ),
         SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:  TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 3),
              Text(
                "**** $last4",
                style:  TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        Text(
          status,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.green : Colors.red,
          ),
        ),
      ],
    ),
  );
}
