// SCREEN 7 — Permissions
import 'package:flutter/material.dart';
import 'app_theme.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final perms = [
      {'icon': Icons.contacts, 'title': 'Contacts', 'desc': 'To message your contacts'},
      {'icon': Icons.camera_alt, 'title': 'Camera', 'desc': 'To take photos and videos'},
      {'icon': Icons.mic, 'title': 'Microphone', 'desc': 'To record voice messages'},
      {'icon': Icons.photo_library, 'title': 'Photos & Files', 'desc': 'To share media'},
      {'icon': Icons.location_on, 'title': 'Location', 'desc': 'To share your location'},
      {'icon': Icons.notifications, 'title': 'Notifications', 'desc': 'To receive messages'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions needed')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('WhatsApp needs access to these permissions to work correctly.',
                style: TextStyle(color: AppColors.grey), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: perms.length,
                itemBuilder: (_, i) => Card(
                  child: ListTile(
                    leading: Icon(perms[i]['icon'] as IconData, color: AppColors.teal),
                    title: Text(perms[i]['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(perms[i]['desc'] as String),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () {
                // Replace with Navigator.pushAndRemoveUntil(...) to your
                // app's main Chats List screen once that module is added.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Onboarding complete! Continue to main app.')),
                );
              },
              child: const Text('CONTINUE'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}