import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor: Colors.grey.shade100,


      body: SafeArea(

        child: SingleChildScrollView(

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [


              // Top Header

              Container(

                padding: const EdgeInsets.all(25),

                height: 260,


                decoration: const BoxDecoration(

                  gradient: LinearGradient(

                    colors: [

                      Color(0xff111111),

                      Color(0xff434343),

                    ],

                  ),

                  borderRadius: BorderRadius.only(

                    bottomLeft: Radius.circular(40),

                    bottomRight: Radius.circular(40),

                  ),

                ),



                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,


                  children: [


                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,


                      children: [


                        const Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,


                          children: [


                            Text(

                              "Welcome 👋",

                              style: TextStyle(

                                color: Colors.white70,

                                fontSize:16,

                              ),

                            ),



                            SizedBox(height:5),



                            Text(

                              "Fashion Store",

                              style: TextStyle(

                                color:Colors.white,

                                fontSize:32,

                                fontWeight:
                                FontWeight.bold,

                              ),

                            ),


                          ],

                        ),



                        CircleAvatar(

                          backgroundColor:
                          Colors.white,

                          child: Icon(

                            Icons.shopping_bag,

                            color:
                            Colors.black,

                          ),

                        )


                      ],

                    ),



                    const SizedBox(height:30),



                    Container(

                      height:55,


                      decoration:BoxDecoration(

                        color:Colors.white,

                        borderRadius:
                        BorderRadius.circular(30),

                      ),


                      child:const TextField(

                        decoration:InputDecoration(

                          hintText:
                          "Search clothes...",

                          prefixIcon:
                          Icon(Icons.search),

                          border:
                          InputBorder.none,

                        ),

                      ),

                    )



                  ],

                ),

              ),





              const SizedBox(height:25),





              // Categories

              sectionTitle("Categories"),



              const SizedBox(height:15),



              SizedBox(

                height:100,


                child:ListView(

                  scrollDirection:
                  Axis.horizontal,


                  padding:
                  const EdgeInsets.symmetric(
                    horizontal:20
                  ),


                  children:[


                    category(
                      "Men",
                      Icons.man,
                    ),


                    category(
                      "Women",
                      Icons.woman,
                    ),


                    category(
                      "Shoes",
                      Icons.shopping_bag,
                    ),


                    category(
                      "Watch",
                      Icons.watch,
                    ),


                    category(
                      "Bag",
                      Icons.shopping_bag_outlined,
                    ),


                  ],


                ),

              ),




              const SizedBox(height:30),




              // Discount Banner


              Container(

                margin:
                const EdgeInsets.symmetric(
                  horizontal:20
                ),


                height:150,


                decoration:BoxDecoration(

                  gradient:const LinearGradient(

                    colors:[

                      Colors.pink,

                      Colors.orange,

                    ]

                  ),


                  borderRadius:
                  BorderRadius.circular(25),

                ),



                child:const Padding(

                  padding:EdgeInsets.all(25),


                  child:Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children:[


                      Text(

                        "50% OFF",

                        style:TextStyle(

                          color:Colors.white,

                          fontSize:35,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      Text(

                        "New Fashion Collection",

                        style:TextStyle(

                          color:Colors.white,

                          fontSize:16,

                        ),

                      )

                    ],


                  ),

                ),

              ),





              const SizedBox(height:30),




              sectionTitle(
                "New Arrivals"
              ),



              const SizedBox(height:15),




              GridView.builder(

                shrinkWrap:true,

                physics:
                const NeverScrollableScrollPhysics(),


                padding:
                const EdgeInsets.all(20),


                itemCount:6,


                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(

                  crossAxisCount:2,

                  childAspectRatio:
                  0.65,

                  crossAxisSpacing:15,

                  mainAxisSpacing:15,

                ),



                itemBuilder:(context,index){


                  return productCard(

                    "T-Shirt ${index+1}",

                    "\$${20+index}",

                  );


                },


              ),




              const SizedBox(height:30),




              sectionTitle(
                "Popular"
              ),



              const SizedBox(height:15),



              productRow(
                "Nike Shoes",
                "\$120",
                Icons.sports,

              ),


              productRow(
                "Leather Bag",
                "\$80",
                Icons.shopping_bag,

              ),



              const SizedBox(height:40),


            ],


          ),

        ),

      ),


    );


  }






Widget category(String name, IconData icon){


return Container(

width:90,

margin:
const EdgeInsets.only(right:15),


decoration:BoxDecoration(

color:Colors.white,

borderRadius:
BorderRadius.circular(20),

),


child:Column(

mainAxisAlignment:
MainAxisAlignment.center,


children:[


Icon(

icon,

color:Colors.black,

),


const SizedBox(height:8),


Text(name),


],


),


);


}





Widget productCard(
String name,
String price
){


return Container(


decoration:BoxDecoration(

color:Colors.white,

borderRadius:
BorderRadius.circular(20),

),


child:Column(

children:[


Expanded(

child:Container(

decoration:BoxDecoration(

color:Colors.grey.shade200,

borderRadius:
BorderRadius.circular(20),

),


child:const Center(

child:Icon(

Icons.checkroom,

size:60,

),

),

),

),



Padding(

padding:
const EdgeInsets.all(12),


child:Column(

crossAxisAlignment:
CrossAxisAlignment.start,


children:[


Text(

name,

style:const TextStyle(

fontWeight:
FontWeight.bold,

),

),



Text(

price,

style:const TextStyle(

color:Colors.red,

fontWeight:
FontWeight.bold,

),

)


],


),

)


],


),


);


}





Widget productRow(
String name,
String price,
IconData icon
){


return Container(

margin:
const EdgeInsets.symmetric(
horizontal:20,
vertical:8
),


padding:
const EdgeInsets.all(15),


decoration:BoxDecoration(

color:Colors.white,

borderRadius:
BorderRadius.circular(20),

),


child:Row(

children:[


CircleAvatar(

child:Icon(icon),

),



const SizedBox(width:15),



Expanded(

child:Text(

name,

style:const TextStyle(

fontSize:18,

fontWeight:
FontWeight.bold,

),

),

),



Text(

price,

style:const TextStyle(

color:Colors.green,

fontWeight:
FontWeight.bold,

),

)


],


),


);


}





Widget sectionTitle(String text){


return Padding(

padding:
const EdgeInsets.symmetric(
horizontal:20
),


child:Text(

text,

style:const TextStyle(

fontSize:22,

fontWeight:
FontWeight.bold,

),

),

);


}


}