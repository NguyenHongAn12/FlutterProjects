import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileCard(),
    ),
  );
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Card"),
      ),

      body: Center(
        child: Card(
          elevation: 5,

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                const CircleAvatar(
                  radius: 50,
                  child: Icon(
                    Icons.person,
                    size: 50,
                  ),
                ),

                const SizedBox(height:20),

                const Text(
                  "Nguyen Van A",
                  style: TextStyle(
                    fontSize:24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "Information Technology",
                ),

                const SizedBox(height:10),

                const Text(
                  "Flutter Student Developer",
                ),

                const SizedBox(height:20),

                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Contact"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}