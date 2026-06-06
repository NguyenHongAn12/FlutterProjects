import 'package:flutter/material.dart';

void main() {

 runApp(
   MaterialApp(
     home: CounterApp(),
   ),
 );
}

class CounterApp extends StatefulWidget {

 const CounterApp({super.key});

 @override
 State<CounterApp> createState()=>_CounterAppState();
}

class _CounterAppState extends State<CounterApp>{

 int count=0;

 @override
 Widget build(BuildContext context){

   return Scaffold(

     appBar: AppBar(
       title: const Text("Counter"),
     ),

     body: Center(

       child: Column(

         mainAxisAlignment:
         MainAxisAlignment.center,

         children: [

           Text(
             "$count",
             style: TextStyle(
               fontSize:50,
               color: count>10
                   ? Colors.red
                   : Colors.black,
             ),
           ),

           Row(

             mainAxisAlignment:
             MainAxisAlignment.center,

             children: [

               ElevatedButton(

                 onPressed:(){

                   setState(() {

                     count++;

                   });

                 },

                 child: const Text("+"),
               ),

               const SizedBox(width:10),

               ElevatedButton(

                 onPressed:(){

                   setState(() {

                     count--;

                   });

                 },

                 child: const Text("-"),
               ),

               const SizedBox(width:10),

               ElevatedButton(

                 onPressed:(){

                   setState(() {

                     count=0;

                   });

                 },

                 child: const Text("Reset"),
               )

             ],
           )

         ],
       ),
     ),
   );
 }
}