import 'package:flutter/material.dart';

void main() {
  debugDisableShadows = true;
  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Instagram Test')),
        body: ListView(
          children: [
            // Test stories
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    width: 70,
                    margin: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          // ignore: prefer_const_constructors
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.pink,
                          ),
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                        Text('User $index'),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Test posts
            for (int i = 0; i < 3; i++)
              Container(
                margin: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text('User $i'),
                    ),
                    Container(
                      height: 300,
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.image, size: 50)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
                          IconButton(icon: const Icon(Icons.comment), onPressed: () {}),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}