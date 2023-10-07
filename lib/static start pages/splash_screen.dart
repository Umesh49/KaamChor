import 'package:flutter/material.dart';
import 'package:kaamchor/static%20start%20pages/start_page.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;
  bool _showWhitePadding = true;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() async {
    _controller = VideoPlayerController.asset(
      'assets/splashscreen/Intro.mp4',
    );
    await _controller.initialize();
    _controller.play();

    Future.delayed(const Duration(seconds: 2, milliseconds: 900), () {
      setState(() {
        _showWhitePadding = false;
      });
      Future.delayed(const Duration(milliseconds: 160), () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const StartPage(),
          ),
        );
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          _showWhitePadding ? Colors.white : const Color(0xFF678D98),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding:
              _showWhitePadding ? const EdgeInsets.all(16.0) : EdgeInsets.zero,
          child: _controller.value.isInitialized
              ? AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                )
              : Container(),
        ),
      ),
    );
  }
}
