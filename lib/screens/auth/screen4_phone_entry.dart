// SCREEN 4 — Phone number entry
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screen5_otp.dart';

class PhoneEntryScreen extends StatefulWidget {
  final String country;
  final String code;
  const PhoneEntryScreen({super.key, required this.country, required this.code});
  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter your phone number')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'WhatsApp will send an SMS to verify your phone number.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.grey),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.accent))),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      children: [
                        Text(widget.code, style: const TextStyle(fontSize: 16)),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: 'Phone number',
                        hintStyle: TextStyle(color: AppColors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.country, style: const TextStyle(color: AppColors.teal, fontSize: 13)),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(160, 46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OtpScreen(phone: '${widget.code} ${_ctrl.text}')),
              ),
              child: const Text('NEXT'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}