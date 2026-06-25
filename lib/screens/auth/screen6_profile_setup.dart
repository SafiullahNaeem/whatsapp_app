// SCREEN 6 — Profile setup
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screen7_permissions.dart';

class UserAvatar extends StatelessWidget {
  final String name;
  final double radius;

  const UserAvatar({super.key, required this.name, required this.radius});

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.characters.take(2).join().toUpperCase();
    return '${parts.first.characters.first}${parts.last.characters.first}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.teal,
      child: Text(
        initials,
        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});
  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameCtrl = TextEditingController(text: 'Ahmad');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile info')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text('Please provide your name and an optional profile photo.',
                textAlign: TextAlign.center, style: TextStyle(color: AppColors.grey)),
            const SizedBox(height: 32),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                UserAvatar(name: _nameCtrl.text, radius: 56),
                Container(
                  decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
                  padding: const EdgeInsets.all(6),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _nameCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Your name',
                labelStyle: TextStyle(color: AppColors.teal),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                focusedBorder:
                    UnderlineInputBorder(borderSide: BorderSide(color: AppColors.accent, width: 2)),
                suffixIcon: Icon(Icons.emoji_emotions_outlined, color: AppColors.grey),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(160, 46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () =>
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PermissionsScreen())),
              child: const Text('NEXT'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}