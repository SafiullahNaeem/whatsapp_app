// SCREEN 11 — Search Overlay
// Location: lib/screens/main/search_screen.dart

import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../chat/individual_chat_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  String _query = '';

  // Sample data pools
  final _contacts = [
    {'name': 'Ahmed Ali', 'phone': '+92 300 1234567'},
    {'name': 'Sara Khan', 'phone': '+92 321 9876543'},
    {'name': 'Usman Malik', 'phone': '+92 333 1122334'},
    {'name': 'Fatima Zahra', 'phone': '+92 311 5566778'},
    {'name': 'Dr. Hassan', 'phone': '+92 345 9988776'},
    {'name': 'Family Group', 'phone': '6 members'},
    {'name': 'Work Team', 'phone': '12 members'},
    {'name': 'College Friends', 'phone': '18 members'},
  ];

  final _messages = [
    {'from': 'Ahmed Ali', 'msg': 'Are you free tomorrow for a meeting?', 'time': 'Mon'},
    {'from': 'Sara Khan', 'msg': 'I sent you the files, please check your email', 'time': 'Sun'},
    {'from': 'Family Group', 'msg': 'Ammi: Dinner is ready, come downstairs!', 'time': 'Sat'},
    {'from': 'Work Team', 'msg': 'Team: Meeting rescheduled to Thursday 3pm', 'time': 'Fri'},
    {'from': 'Dr. Hassan', 'msg': 'Take the medicine after every meal', 'time': 'Last week'},
  ];

  List<Map<String, String>> get _filteredContacts => _query.isEmpty
      ? []
      : _contacts
          .where((c) => c['name']!.toLowerCase().contains(_query.toLowerCase()))
          .toList();

  List<Map<String, String>> get _filteredMessages => _query.isEmpty
      ? []
      : _messages
          .where((m) =>
              m['msg']!.toLowerCase().contains(_query.toLowerCase()) ||
              m['from']!.toLowerCase().contains(_query.toLowerCase()))
          .toList();

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Widget _highlight(String text) {
    if (_query.isEmpty) return Text(text);
    final lower = text.toLowerCase();
    final idx = lower.indexOf(_query.toLowerCase());
    if (idx < 0) return Text(text);
    return RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black87, fontSize: 14),
        children: [
          TextSpan(text: text.substring(0, idx)),
          TextSpan(
            text: text.substring(idx, idx + _query.length),
            style: const TextStyle(
                backgroundColor: Color(0xFFFFEB3B), fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(idx + _query.length)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            autofocus: true,
            onChanged: (v) => setState(() => _query = v),
            style: const TextStyle(color: Colors.white, fontSize: 16),
            decoration: const InputDecoration(
              hintText: 'Search chats, messages...',
              hintStyle: TextStyle(color: Colors.white60),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
          ),
        ),
        bottom: TabBar(
          controller: _tab,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(text: 'ALL'),
            Tab(text: 'CHATS'),
            Tab(text: 'MESSAGES'),
          ],
        ),
      ),
      body: _query.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.search, size: 72, color: AppColors.grey),
                  SizedBox(height: 16),
                  Text('Search chats, messages and contacts',
                      style: TextStyle(color: AppColors.grey)),
                ],
              ),
            )
          : TabBarView(
              controller: _tab,
              children: [
                // ALL tab
                ListView(
                  children: [
                    if (_filteredContacts.isNotEmpty) ...[
                      const SectionHeader(title: 'Contacts & Groups'),
                      ..._filteredContacts.map((c) => ListTile(
                            leading: UserAvatar(name: c['name']!),
                            title: _highlight(c['name']!),
                            subtitle: Text(c['phone']!,
                                style: const TextStyle(fontSize: 13)),
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        IndividualChatScreen(name: c['name']!))),
                          )),
                    ],
                    if (_filteredMessages.isNotEmpty) ...[
                      const SectionHeader(title: 'Messages'),
                      ..._filteredMessages.map((m) => ListTile(
                            leading: UserAvatar(name: m['from']!),
                            title: Text(m['from']!,
                                style:
                                    const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: _highlight(m['msg']!),
                            trailing: Text(m['time']!,
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.grey)),
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        IndividualChatScreen(name: m['from']!))),
                          )),
                    ],
                    if (_filteredContacts.isEmpty && _filteredMessages.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 64),
                          child: Text('No results for "$_query"',
                              style: const TextStyle(color: AppColors.grey)),
                        ),
                      ),
                  ],
                ),

                // CHATS tab
                _filteredContacts.isEmpty
                    ? Center(
                        child: Text('No chats found for "$_query"',
                            style: const TextStyle(color: AppColors.grey)))
                    : ListView.builder(
                        itemCount: _filteredContacts.length,
                        itemBuilder: (_, i) {
                          final c = _filteredContacts[i];
                          return ListTile(
                            leading: UserAvatar(name: c['name']!),
                            title: _highlight(c['name']!),
                            subtitle: Text(c['phone']!),
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        IndividualChatScreen(name: c['name']!))),
                          );
                        },
                      ),

                // MESSAGES tab
                _filteredMessages.isEmpty
                    ? Center(
                        child: Text('No messages found for "$_query"',
                            style: const TextStyle(color: AppColors.grey)))
                    : ListView.builder(
                        itemCount: _filteredMessages.length,
                        itemBuilder: (_, i) {
                          final m = _filteredMessages[i];
                          return ListTile(
                            leading: UserAvatar(name: m['from']!),
                            title: Text(m['from']!,
                                style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: _highlight(m['msg']!),
                            trailing: Text(m['time']!,
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.grey)),
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        IndividualChatScreen(name: m['from']!))),
                          );
                        },
                      ),
              ],
            ),
    );
  }
}