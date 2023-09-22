import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:share/share.dart';

class InviteFriends extends StatelessWidget {
  const InviteFriends({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        backgroundColor: appBarColor,
        centerTitle: true,
        title: Text(
          "Invite Friends",
          style: appBarTextStyle,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  "Help your friends know about KaamChor and lead them on their KaamChor journey together. Become KaamChor!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 22,
                    color: Colors.teal,
                  ),
                ),
              ),
              Card(
                shape: const CircleBorder(),
                elevation: 5,
                child: InkWell(
                  onTap: () {
                    _shareText("Join KaamChor and get the job done!");
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        "Share",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _shareText(String message) {
    Share.share(message, subject: 'Join KaamChor and make your life easier!');
  }
}
