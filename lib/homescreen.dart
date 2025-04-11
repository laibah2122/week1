import 'package:flutter/material.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<String> items = <String>['Pizza','Biryani','Burger','Vegi Salad', 'Chana Chaat'];
  String dropdownValue = 'Pizza';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: (){},
        tooltip: 'Increment',
        child: Icon(Icons.add,
          color: Colors.white,),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.pink,

        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home,
                color: Color(0xFF5100FF),
              ),
              label: ""
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.heart_broken_outlined,
                  color: Colors.blue
              ),
              label: ""
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_shopping_cart_sharp,
                color: Colors.blue,
              ),
              label: ""
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person,
                color: Colors.blue,
              ),
              label: ""
          ),
        ],
      ),
      body: SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Color(0xFFEFB4C8),
                  Color(0xFFE1CC9F),
                ]
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
                children: [
                  Center(
                    child: Text(
                      "Explore Categories",
                      style: TextStyle(
                          color: Color(0xFF9546A3),
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          fontStyle: FontStyle.italic
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 4),
                        width: 300,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blueGrey,width: 4)
                        ),
                        child: DropdownButton<String>(
                          isExpanded: true,
                          iconSize: 30,
                          icon: Icon(Icons.arrow_drop_down,color:Colors.red),
                          onChanged: (String? newValue){
                            setState(() {
                              dropdownValue = newValue!;
                            });
                          },
                          value: dropdownValue,
                          items: items.map<DropdownMenuItem<String>>(
                                (String value) {
                              return DropdownMenuItem(
                                value: value,
                                child: Text(value,
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),

                              );
                            },
                          ).toList(),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 140,right: 110),
                    child: Text(
                      "The Most Spicy Food",
                      style: TextStyle(
                          color: Color(0xFF000059),
                          fontWeight: FontWeight.bold,
                          fontSize: 25
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/biryani.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Spicy Chicken Biryani",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 36),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/burger.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Burger",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 173),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/pizza.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                       "Pizza",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 187),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/saalad2.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Salaad",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 181),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/slad.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Chana Chaat",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 125),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Container(
                      width: 390,
                      height: 150,
                      child: Card(
                          child:Column(
                            children: [
                              Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(),
                                      child: Image.asset(
                                        "assets/images/biryani.png",
                                        width: 60,
                                        height: 60,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Spicy Chicken Biryani",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF9546A3),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 36),
                                      child: Icon(
                                        Icons.star,
                                        color: Color(0xFFFB780E),
                                      ),
                                    ),
                                    Text(
                                      "(4.6)",
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text(
                                  "I'm Lovin' It. Finger Lickin' Good.Think Outside the Gather 'Round",
                                  style: TextStyle(
                                    color: Color(0xFFBFBBC1),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 80),
                                    child: Text(
                                      "\$20",
                                      style: TextStyle(
                                        color: Color(0xFFFB780E),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 190),
                                    child: Icon(
                                      Icons.heart_broken_outlined,
                                      color: Colors.red,
                                    ),
                                  ),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.red,
                                  )

                                ],
                              ),


                            ],
                          )


                      ),
                    ),
                  ),

                ]),
          ),
        ),
      ),
    );
  }
}