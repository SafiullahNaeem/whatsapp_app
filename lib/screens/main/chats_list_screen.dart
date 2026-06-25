// SCREEN 8 — Chats List (Main App Shell)
// Location: lib/screens/main/chats_list_screen.dart

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../chat/individual_chat_screen.dart';
import '../chat/group_chat_screen.dart';
import 'search_screen.dart';
import 'qr_scanner_screen.dart';
import 'starred_messages_screen.dart';
import 'archived_chats_screen.dart';
import '../settings/settings_screen.dart';
import '../status/status_list_screen.dart';
import '../calls/calls_list_screen.dart';
import '../groups/new_group_select_screen.dart';

class ChatsListScreen extends StatefulWidget {
  const ChatsListScreen({super.key});
  @override
  State<ChatsListScreen> createState() => _ChatsListScreenState();
}

class _ChatsListScreenState extends State<ChatsListScreen> {
  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'Ahmed Ali',
      'msg': 'Are you free tomorrow?',
      'time': '10:30',
      'unread': 2,
      'online': true,
      'isGroup': false,
    },
    {
      'name': 'Family Group',
      'msg': 'Ammi: Dinner is ready! 🍽️',
      'time': '9:15',
      'unread': 5,
      'online': false,
      'isGroup': true,
    },
    {
      'name': 'Sara Khan',
      'msg': 'Thanks for the help 😊',
      'time': 'Yesterday',
      'unread': 0,
      'online': true,
      'isGroup': false,
    },
    {
      'name': 'Work Team',
      'msg': 'Meeting at 3pm sharp',
      'time': 'Yesterday',
      'unread': 0,
      'online': false,
      'isGroup': true,
    },
    {
      'name': 'Usman Malik',
      'msg': '✓✓ Seen',
      'time': 'Mon',
      'unread': 0,
      'online': false,
      'isGroup': false,
    },
    {
      'name': 'Fatima Zahra',
      'msg': '🎤 Voice message',
      'time': 'Mon',
      'unread': 1,
      'online': false,
      'isGroup': false,
    },
    {
      'name': 'Dr. Hassan',
      'msg': 'Your appointment is confirmed',
      'time': 'Sun',
      'unread': 0,
      'online': false,
      'isGroup': false,
    },
    {
      'name': 'College Friends',
      'msg': 'Bilal: Reunion this Saturday?',
      'time': 'Sun',
      'unread': 12,
      'online': false,
      'isGroup': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WhatsApp'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              tooltip: 'Search',
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const SearchScreen())),
            ),
            IconButton(
              icon: const Icon(Icons.qr_code_scanner),
              tooltip: 'QR Scanner',
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const QrScannerScreen())),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                switch (value) {
                  case 'new_group':
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const NewGroupSelectScreen()));
                    break;
                  case 'starred':
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const StarredMessagesScreen()));
                    break;
                  case 'archived':
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const ArchivedChatsScreen()));
                    break;
                  case 'settings':
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const SettingsScreen()));
                    break;
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'new_group', child: Text('New group')),
                PopupMenuItem(value: 'starred', child: Text('Starred messages')),
                PopupMenuItem(value: 'archived', child: Text('Archived chats')),
                PopupMenuItem(value: 'settings', child: Text('Settings')),
              ],
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: 'CHATS'),
              Tab(text: 'STATUS'),
              Tab(text: 'CALLS'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ── CHATS TAB ──────────────────────────────────────────
            ListView.builder(
              itemCount: _chats.length,
              itemBuilder: (_, i) {
                final c = _chats[i];
                final int unread = c['unread'] as int;
                return Column(
                  children: [
                    ListTile(
                      leading: Stack(
                        children: [
                          UserAvatar(
                            name: c['name'] as String,
                            color: (c['isGroup'] as bool)
                                ? AppColors.primaryDark
                                : AppColors.teal,
                          ),
                          if (c['online'] as bool)
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 1.5),
                                ),
                              ),
                            ),
                        ],
                      ),
                      title: Text(
                        c['name'] as String,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Row(
                        children: [
                          if (c['isGroup'] as bool)
                            const Icon(Icons.group, size: 14, color: AppColors.grey),
                          if (c['isGroup'] as bool) const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              c['msg'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: unread > 0 ? Colors.black87 : AppColors.grey,
                                fontWeight: unread > 0 ? FontWeight.w500 : FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            c['time'] as String,
                            style: TextStyle(
                              fontSize: 12,
                              color: unread > 0 ? AppColors.accent : AppColors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (unread > 0)
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '$unread',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          else
                            const SizedBox(height: 18),
                        ],
                      ),
                      onTap: () {
                        if (c['isGroup'] as bool) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  GroupChatScreen(groupName: c['name'] as String),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  IndividualChatScreen(name: c['name'] as String),
                            ),
                          );
                        }
                        setState(() => _chats[i]['unread'] = 0);
                      },
                    ),
                    const Divider(height: 1, indent: 72),
                  ],
                );
              },
            ),

            // ── STATUS TAB ─────────────────────────────────────────
            const StatusListScreen(),

            // ── CALLS TAB ──────────────────────────────────────────
            const CallsListScreen(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const NewGroupSelectScreen())),
          tooltip: 'New chat',
          child: const Icon(Icons.chat),
        ),
      ),
    );
  }
}