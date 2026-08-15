import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/chat/messages.dart';
import '../widgets/chat/new_message.dart';

class ChatScreen extends StatefulWidget {
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    void initState() {
      final fbm = FirebaseMessaging();
      fbm.requestNotificationPermissions();
      fbm.configure(onMessage: (msg) {
        print(msg);
        return;
      }, onLaunch: (msg) {
        print(msg);
        return;
      }, onResume: (msg) {
        print(msg);
        return;
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crow'),
        actions: [
          DropdownButton(
            underline: Container(),
            icon: const Icon(Icons.more_vert),
            items:
            items: [
              DropdownMenuItem(
                child: SizedBox(
                  child: Row(
                    children: <Widget>[
                      Icon(
                        Icons.exit_to_app,
                        color: Colors.pink,
                      ),
                      Text('Logout'),
                      SizedBox(
                        height: 8,
                        width: 8,
                      ),
                    ],
                  ),
                ),
                value: 'logout',
              ),
            ],
            onChanged: (itemIdentifier) {
              if (itemIdentifier == 'logout') {
                FirebaseAuth.instance.signOut();
              }
            },
          ),
        ],
      ),
      // body: StreamBuilder(
      //   stream: Firestore.instance
      //       .collection('chat/6rGnzKCWeeUZjaJ1z1eY/messages')
      //       .snapshots(),
      //   builder: (context, streamSnapShot) {
      //     if (streamSnapShot.connectionState == ConnectionState.waiting) {
      //       return const Center(child: CircularProgressIndicator.adaptive());
      //     }
      //     final documents = streamSnapShot.data.documents;

      //     return ListView.builder(
      //         itemCount: documents.length,
      //         itemBuilder: (context, index) {
      //           return Container(
      //             padding: const EdgeInsets.all(8),
      //             child: Text(documents[index]['text']),
      //           );
      //         });
      //   },
      // ),
      body: Container(
        child: Column(
          children: <Widget>[Expanded(child: Messages()), NewMessage()],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Firestore.instance
      //         .collection('chats/6rGnzKCWeeUZjaJ1z1eY/messages')
      //         .add({'text': ' was added by clickong buttons'});
      //   },
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
