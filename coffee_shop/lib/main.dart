import 'package:flutter/material.dart';

void main(){

 runApp(
   MaterialApp(
     home: CoffeeShop(),
   ),
 );
}

class CoffeeShop extends StatefulWidget{

 const CoffeeShop({super.key});

 @override
 State<CoffeeShop> createState()
 => _CoffeeShopState();
}

class _CoffeeShopState
extends State<CoffeeShop>{

 int coffee=0;

 int milkTea=0;

 int cake=0;

 double total(){

   return coffee*2+
       milkTea*3.5+
       cake*2.5;

 }

 @override
 Widget build(BuildContext context){

   return Scaffold(

     appBar: AppBar(
       title: const Text(
         "Coffee Shop",
       ),
     ),

     body: Padding(

       padding:
       const EdgeInsets.all(20),

       child: Column(

         children: [

           Text(
             "Coffee: $coffee",
           ),

           ElevatedButton(

             onPressed:(){

               setState(() {

                 coffee++;

               });

             },

             child:
             const Text("+ Coffee"),
           ),

           Text(
             "Milk Tea: $milkTea",
           ),

           ElevatedButton(

             onPressed:(){

               setState(() {

                 milkTea++;

               });

             },

             child:
             const Text("+ Milk Tea"),
           ),

           Text(
             "Cake: $cake",
           ),

           ElevatedButton(

             onPressed:(){

               setState(() {

                 cake++;

               });

             },

             child:
             const Text("+ Cake"),
           ),

           const SizedBox(height:20),

           Text(
             "Total: \$${total()}",
             style: const TextStyle(
               fontSize:30,
             ),
           )

         ],
       ),
     ),
   );
 }
}