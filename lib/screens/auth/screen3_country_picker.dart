// SCREEN 3 — Country picker
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screen4_phone_entry.dart';

class CountryPickerScreen extends StatefulWidget {
  const CountryPickerScreen({super.key});
  @override
  State<CountryPickerScreen> createState() => _CountryPickerScreenState();
}

class _CountryPickerScreenState extends State<CountryPickerScreen> {
  final _countries = [
    {'name': 'Pakistan', 'code': '+92', 'flag': '🇵🇰'},
    {'name': 'United States', 'code': '+1', 'flag': '🇺🇸'},
    {'name': 'United Kingdom', 'code': '+44', 'flag': '🇬🇧'},
    {'name': 'India', 'code': '+91', 'flag': '🇮🇳'},
    {'name': 'Germany', 'code': '+49', 'flag': '🇩🇪'},
    {'name': 'France', 'code': '+33', 'flag': '🇫🇷'},
    {'name': 'Australia', 'code': '+61', 'flag': '🇦🇺'},
    {'name': 'Canada', 'code': '+1', 'flag': '🇨🇦'},
    {'name': 'UAE', 'code': '+971', 'flag': '🇦🇪'},
    {'name': 'Saudi Arabia', 'code': '+966', 'flag': '🇸🇦'},
  ];
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered =
        _countries.where((c) => c['name']!.toLowerCase().contains(_query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a country')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search countries',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF0F0F0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final c = filtered[i];
                return ListTile(
                  leading: Text(c['flag']!, style: const TextStyle(fontSize: 28)),
                  title: Text(c['name']!),
                  trailing: Text(c['code']!, style: const TextStyle(color: AppColors.grey)),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PhoneEntryScreen(country: c['name']!, code: c['code']!),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}