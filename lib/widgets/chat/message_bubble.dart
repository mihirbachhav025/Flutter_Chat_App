import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final Key key;
  final String username;

  var userImage;
  MessageBubble(
      this.userImage, this.message, this.isMe, this.key, this.username);
  @override
  Widget build(BuildContext context) {
    return Stack(clipBehavior: Clip.none, children: <Widget>[
      Row(
          mainAxisAlignment:
              !isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: <Widget>[
            Container(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      username,
                      style: TextStyle(
                          color: isMe ? Colors.black : Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      message,
                      softWrap: true,
                      style: TextStyle(
                        color: isMe ? Colors.black : Colors.white,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ]),
              decoration: BoxDecoration(
                color: isMe ? Colors.green[100] : Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                  bottomLeft: !isMe ? Radius.circular(0) : Radius.circular(12),
                  bottomRight: isMe ? Radius.circular(0) : Radius.circular(12),
                ),
              ),
              width: 140,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            ),
          ]),
      isMe
          ? Positioned(
              child: CircleAvatar(
                backgroundImage: NetworkImage(
                  userImage,
                ),
                radius: 19,
              ),
              top: -8,
              left: 190,
            )
          : Positioned(
              child: CircleAvatar(
                backgroundImage: NetworkImage(
                  userImage,
                ),
                radius: 19,
              ),
              top: -8,
              right: 190,
            ),
    ]);
  }
}
