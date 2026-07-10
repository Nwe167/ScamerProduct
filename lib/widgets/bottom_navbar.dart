import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

import '../screens/home_screen.dart';
import '../screens/product_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/wheel_game_screen.dart';



class BottomNavbar extends StatefulWidget {

  const BottomNavbar({super.key});


  @override
  State<BottomNavbar> createState()
      => _BottomNavbarState();

}



class _BottomNavbarState extends State<BottomNavbar> {


int currentIndex = 0;



final List<Widget> pages = [

  const HomeScreen(),

  const ProductScreen(),

  const WheelGameScreen(),

  const CartScreen(),

  const ProfileScreen(),

];





void changePage(int index){

  setState((){

    currentIndex=index;

  });

}





@override
Widget build(BuildContext context){


final cartCount =
context.watch<CartProvider>()
.items.length;



return Scaffold(


body:
pages[currentIndex],



bottomNavigationBar:


Container(


decoration:
BoxDecoration(

color:Colors.white,

borderRadius:
const BorderRadius.only(

topLeft:
Radius.circular(30),

topRight:
Radius.circular(30),

),


boxShadow:[

BoxShadow(

color:
Colors.grey.shade300,

blurRadius:10,

)

]

),





child:
ClipRRect(

borderRadius:
const BorderRadius.only(

topLeft:
Radius.circular(30),

topRight:
Radius.circular(30),

),



child:
BottomNavigationBar(


currentIndex:
currentIndex,


onTap:
changePage,


type:
BottomNavigationBarType.fixed,


selectedItemColor:
Colors.deepPurple,


unselectedItemColor:
Colors.grey,




items:[



const BottomNavigationBarItem(

icon:
Icon(Icons.home),

label:"Home",

),





const BottomNavigationBarItem(

icon:
Icon(Icons.shopping_bag),

label:"Products",

),






const BottomNavigationBarItem(

icon:
Icon(Icons.casino),

label:"Game",

),






BottomNavigationBarItem(

label:"Cart",


icon:
Badge(


isLabelVisible:
cartCount > 0,


label:
Text(

"$cartCount",

style:
const TextStyle(

color:
Colors.white,

fontSize:11,

),

),



backgroundColor:
Colors.red,


child:
const Icon(

Icons.shopping_cart,

),

),


),






const BottomNavigationBarItem(

icon:
Icon(Icons.person),

label:"Profile",

),





],


),


),


),


);



}



}