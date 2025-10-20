import 'package:flutter/material.dart';
import 'package:ppkd_b4_sofy/login/login.dart';

class HomeScreen extends StatelessWidget {
  final List<String> items = List.generate(5, (index) => 'Genre ${index + 1}');

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        // centerTitle: true,
        automaticallyImplyLeading: false,
        leading: Icon(Icons.home),
      ),
      body: Column(
        children: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginDay13()),
                );
              },
              child: Text('Back to Login'),
            ),
          ),
        ],
      ),

      // ListView.builder(
      //   itemCount: items.length,
      //   itemBuilder: (context, index) {
      //     return ListTile(
      //       leading: Icon(Icons.label),
      //       title: Text(items[index]),
      //       onTap: () {
      //         ScaffoldMessenger.of(context).showSnackBar(
      //           SnackBar(content: Text('You clicked ${items[index]}')),
      //         );
      //       },
      //     );
      //   },
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Floating Action Button Pressed')),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
