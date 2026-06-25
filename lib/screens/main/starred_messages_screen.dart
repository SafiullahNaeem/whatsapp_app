// SCREEN 9 — Starred Messages
// Location: lib/screens/main/starred_messages_screen.dart

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../chat/individual_chat_screen.dart';

class StarredMessagesScreen extends StatefulWidget {
  const StarredMessagesScreen({super.key});
  @override
  State<StarredMessagesScreen> createState() => _StarredMessagesScreenState();
}

class _StarredMessagesScreenState extends State<StarredMessagesScreen> {
  final List<Map<String, String>> _starred = [
    {
      'from': 'Ahmed Ali',
      'msg': 'Meeting is confirmed for tomorrow at 3pm. Please don\'t be late!',
      'time': 'Mon, 10:30',
      'chat': 'Ahmed Ali',
    },
    {
      'from': 'Sara Khan',
      'msg': 'The address is: 123 Jinnah Road, Abbottabad. Ring the bell twice.',
      'time': 'Sun, 9:15',
      'chat': 'Sara Khan',
    },
    {
      'from': 'Family Group',
      'msg': 'Eid Mubarak to everyone! May Allah bless us all 🌙',
      'time': 'Last week',
      'chat': 'Family Group',
    },
    {
      'from': 'Work Team',
      'msg': 'Q3 report is due by Friday EOD. Please submit your parts.',
      'time': 'Last week',
      'chat': 'Work Team',
    },
    {
      'from': 'Dr. Hassan',
      'msg': 'Take the medicine twice daily after meals. Follow up in 2 weeks.',
      'time': '2 weeks ago',
      'chat': 'Dr. Hassan',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Starred Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: _starred.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.star_outline, size: 80, color: AppColors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No starred messages',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap and hold on any message,\nthen tap the star icon to save it here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.grey),
                  ),
                ],
              ),
            )
          : ListView.separated(
              itemCount: _starred.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final m = _starred[i];
                return Dismissible(
                  key: Key(m['msg']!),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.amber,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.star_outline, color: Colors.white),
                  ),
                  onDismissed: (_) => setState(() => _starred.removeAt(i)),
                  child: ListTile(
                    leading: UserAvatar(name: m['from']!),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            m['from']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: AppColors.teal,
                            ),
                          ),
                        ),
                        const Icon(Icons.star, color: Colors.amber, size: 14),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(m['msg']!, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(
                          m['time']!,
                          style: const TextStyle(fontSize: 11, color: AppColors.grey),
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => IndividualChatScreen(name: m['chat']!),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}