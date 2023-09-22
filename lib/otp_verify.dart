import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OTP extends StatefulWidget {
  const OTP({Key? key}) : super(key: key);

  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> {
  int _timerCount = 30;
  bool _isResendEnabled = false;
  late Timer _timer;

  void startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        setState(
          () {
            if (_timerCount > 0) {
              _timerCount--;
            } else {
              _isResendEnabled = true;
              _timer.cancel();
            }
          },
        );
      },
    );
  }

  void resetTimer() {
    setState(
      () {
        _timerCount = 30;
        _isResendEnabled = false;
      },
    );
    startTimer();
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "OTP",
          style: TextStyle(
              fontFamily: 'Serif', fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Verification Code",
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "We have sent the code verification to \n +91 86918XXXXX",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Serif',
                color: Colors.black54,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (_) => const OTPTextField()),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Didn't receive code? Try again in ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  _isResendEnabled ? "0 s" : " $_timerCount s",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 15,
                    color: Color(0xFF001FFF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      bottomNavigationBar: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ElevatedButton(
                onPressed: _isResendEnabled ? resetTimer : null,
                style: ElevatedButton.styleFrom(
                  elevation: 20,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  foregroundColor: Colors.teal[300],
                  backgroundColor:
                      _isResendEnabled ? Colors.white : Colors.grey,
                ),
                child: Text(
                  _isResendEnabled ? "Resend" : "Resend ($_timerCount)",
                  style: const TextStyle(
                      fontFamily: 'Serif', fontSize: 16, height: 3.5),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, ''),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.teal[300],
                ),
                child: const Text(
                  "Submit",
                  style:
                      TextStyle(fontFamily: 'Serif', fontSize: 16, height: 3.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OTPTextField extends StatelessWidget {
  const OTPTextField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        width: 68,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.teal[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextFormField(
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 24,
          ),
          decoration: const InputDecoration(
            border: InputBorder.none,
          ),
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly
          ],
          onChanged: (value) {
            if (value.length == 1) {
              FocusScope.of(context).nextFocus();
            }
          },
          onSaved: (pin) {},
        ),
      ),
    );
  }
}
