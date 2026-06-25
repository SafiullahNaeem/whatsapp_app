// SCREEN 5 — OTP verification
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screen6_profile_setup.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  const OtpScreen({super.key, required this.phone});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> _ctrls = List.generate(6, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify your number')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('We have sent an SMS with a code to ${widget.phone}',
                textAlign: TextAlign.center, style: const TextStyle(color: AppColors.grey)),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                6,
                (i) => Container(
                  width: 42,
                  height: 52,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.accent, width: 2)),
                  ),
                  child: TextField(
                    controller: _ctrls[i],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: '', border: InputBorder.none),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    onChanged: (v) {
                      if (v.isNotEmpty && i < 5) FocusScope.of(context).nextFocus();
                      if (_ctrls.every((c) => c.text.isNotEmpty)) {
                        Navigator.push(
                            context, MaterialPageRoute(builder: (_) => const ProfileSetupScreen()));
                      }
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () {},
              child: const Text('Resend SMS', style: TextStyle(color: AppColors.teal)),
            ),
          ],
        ),
      ),
    );
  }
}