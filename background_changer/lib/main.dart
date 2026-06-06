import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorChanger(),
    ),
  );
}

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {

  Color backgroundColor = Colors.white;

  String colorName = "White";

  void changeColor(Color color, String name) {
    setState(() {
      backgroundColor = color;
      colorName = name;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text(
          "Background Changer",
        ),
      ),

      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Text(
              "Current Color: $colorName",
              style: const TextStyle(
                fontSize: 25,
              ),
            ),

            const SizedBox(height:20),

            ElevatedButton(

              onPressed: (){
                changeColor(
                  Colors.red,
                  "Red",
                );
              },

              child: const Text("Red"),
            ),

            ElevatedButton(

              onPressed: (){
                changeColor(
                  Colors.green,
                  "Green",
                );
              },

              child: const Text("Green"),
            ),

            ElevatedButton(

              onPressed: (){
                changeColor(
                  Colors.blue,
                  "Blue",
                );
              },

              child: const Text("Blue"),
            )

          ],
        ),
      ),
    );
  }
}