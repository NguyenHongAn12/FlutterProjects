import 'package:flutter/material.dart';

void main() {

 runApp(
   MaterialApp(
     debugShowCheckedModeBanner:false,
     home: ProductScreen(),
   ),
 );
}

class ProductScreen extends StatelessWidget {

 const ProductScreen({super.key});

 @override
 Widget build(BuildContext context) {

   return Scaffold(

     appBar: AppBar(
       title: const Text("Product Display"),
     ),

     body: Center(

       child: Card(

         child: Padding(

           padding: const EdgeInsets.all(20),

           child: Column(

             mainAxisSize: MainAxisSize.min,

             children: [

               const Icon(
                 Icons.phone_android,
                 size:120,
               ),

               const Text(
                 "iPhone 17",
                 style: TextStyle(
                   fontSize:25,
                   fontWeight: FontWeight.bold,
                 ),
               ),

               const SizedBox(height:10),

               const Text(
                 "\$999",
               ),

               const SizedBox(height:10),

               const Text(
                 "Best smartphone available",
               ),

               const SizedBox(height:20),

               ElevatedButton(
                 onPressed:(){},
                 child: const Text(
                   "Buy Now",
                 ),
               )

             ],
           ),
         ),
       ),
     ),
   );
 }
}