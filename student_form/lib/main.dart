import 'package:flutter/material.dart';

void main(){

 runApp(
   MaterialApp(
     home: StudentForm(),
   ),
 );
}

class StudentForm extends StatefulWidget{

 const StudentForm({super.key});

 @override
 State<StudentForm> createState()
 => _StudentFormState();
}

class _StudentFormState
extends State<StudentForm>{

 final name=TextEditingController();

 final id=TextEditingController();

 final classroom=TextEditingController();

 String output="";

 @override
 Widget build(BuildContext context){

   return Scaffold(

     appBar: AppBar(
       title: const Text(
         "Student Form",
       ),
     ),

     body: Padding(

       padding:
       const EdgeInsets.all(20),

       child: Column(

         children: [

           TextField(
             controller:name,
             decoration:
             const InputDecoration(
               labelText:"Name",
             ),
           ),

           TextField(
             controller:id,
             decoration:
             const InputDecoration(
               labelText:"Student ID",
             ),
           ),

           TextField(
             controller:classroom,
             decoration:
             const InputDecoration(
               labelText:"Class",
             ),
           ),

           ElevatedButton(

             onPressed:(){

               setState(() {

                 output=
                 "${name.text}\n"
                 "${id.text}\n"
                 "${classroom.text}";

               });

             },

             child: const Text(
               "Show Information",
             ),
           ),

           Text(output)

         ],
       ),
     ),
   );
 }
}