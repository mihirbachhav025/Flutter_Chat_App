import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import './chat_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // existing user email Text

                  const SizedBox(height: 24),

                  // existing Open Chat Card

                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: const Text('View Profile'),
                      subtitle: const Text(
                        'View your account information',
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}