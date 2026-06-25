// SCREEN 10 — Archived Chats
// Location: lib/screens/main/archived_chats_screen.dart

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../chat/individual_chat_screen.dart';

class ArchivedChatsScreen extends StatefulWidget {
  const ArchivedChatsScreen({super.key});
  @override
  State<ArchivedChatsScreen> createState() => _ArchivedChatsScreenState();
}

class _ArchivedChatsScreenState extends State<ArchivedChatsScreen> {
  final List<Map<String, dynamic>> _archived = [
    {
      'name': 'Old Colleague',
      'msg': 'Let me know whenever you\'re free!',
      'time': '2 weeks ago',
      'unread': 0,
    },
    {
      'name': 'School Group 2018',
      'msg': 'Haha 😂 those were the days',
      'time': '1 month ago',
      'unread': 3,
    },
    {
      'name': 'Uncle Rashid',
      'msg': 'Come visit us soon, inshallah',
      'time': '1 month ago',
      'unread': 0,
    },
  ];

  void _unarchive(int index) {
    final chat = _archived[index];
    setState(() => _archived.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${chat['name']} unarchived'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () => setState(() => _archived.insert(index, chat)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Archived (${_archived.length})'),
        actions: [
          if (_archived.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'unarchive_all') {
                  setState(() => _archived.clear());
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('All chats unarchived')),
                  );
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'unarchive_all', child: Text('Unarchive all')),
              ],
            ),
        ],
      ),
      body: _archived.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.archive_outlined, size: 80, color: AppColors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No archived chats',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Swipe left on a chat and tap Archive\nto move it here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _archived.length,
              itemBuilder: (_, i) {
                final c = _archived[i];
                return Dismissible(
                  key: Key(c['name']!),
                  // Swipe right → unarchive
                  background: Container(
                    color: AppColors.accent,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.unarchive, color: Colors.white),
                  ),
                  // Swipe left → delete
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    if (direction == DismissDirection.startToEnd) {
                      _unarchive(i);
                    } else {
                      setState(() => _archived.removeAt(i));
                    }
                  },
                  child: Column(
                    children: [
                      ListTile(
                        leading: UserAvatar(name: c['name'] as String),
                        title: Text(
                          c['name'] as String,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          c['msg'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: AppColors.grey),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              c['time'] as String,
                              style: const TextStyle(fontSize: 12, color: AppColors.grey),
                            ),
                            const SizedBox(height: 4),
                            if ((c['unread'] as int) > 0)
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: const BoxDecoration(
                                  color: AppColors.grey,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${c['unread']}',
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ),
                          ],
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => IndividualChatScreen(name: c['name'] as String),
                          ),
                        ),
                      ),
                      const Divider(height: 1, indent: 72),
                    ],
                  ),
                );
              },
            ),
    );
  }
}