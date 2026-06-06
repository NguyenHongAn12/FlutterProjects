import 'package:flutter/material.dart';

void main() {

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner:false,
      home: BusinessCard(),
    ),
  );
}

class BusinessCard extends StatelessWidget {

  const BusinessCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Business Card"),
      ),

      body: Center(

        child: Card(

          child: Padding(

            padding: const EdgeInsets.all(25),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const FlutterLogo(size:80),

                const SizedBox(height:20),

                const Text(
                  "John Smith",
                  style: TextStyle(
                    fontSize:24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "Software Engineer",
                ),

                const SizedBox(height:20),

                Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    const Icon(Icons.phone),

                    const SizedBox(width:10),

                    const Text("0123456789")

                  ],
                ),

                const SizedBox(height:10),

                Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    const Icon(Icons.email),

                    const SizedBox(width:10),

                    const Text("abc@gmail.com")

                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}