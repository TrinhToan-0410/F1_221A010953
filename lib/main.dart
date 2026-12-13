import 'package:flutter/material.dart';

import 'widgets/profile_card.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F1_221A010953',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: ProfilePage(
        dark: _dark,
        onToggleTheme: () => setState(() => _dark = !_dark),
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.dark,
    required this.onToggleTheme,
  });

  final bool dark;
  final VoidCallback onToggleTheme;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _likes = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab F1 – Hồ sơ của tôi'),
        backgroundColor: scheme.primaryContainer,
        actions: [
          IconButton(
            tooltip: 'Đổi giao diện',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.dark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ProfileCard(
                  name: 'Trịnh Thanh Toàn',
                  studentId: '221A010953',
                  className: 'INT421104',
                ),
                const SizedBox(height: 24),
                Text(
                  'Lượt thích: $_likes',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _likes >= 10 ? Colors.red : scheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.filledTonal(
                      tooltip: 'Giảm lượt thích',
                      onPressed: _likes == 0
                          ? null
                          : () => setState(() => _likes--),
                      icon: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: () => setState(() => _likes++),
                      icon: const Icon(Icons.favorite),
                      label: const Text('Thích'),
                    ),
                    const SizedBox(width: 12),
                    IconButton.outlined(
                      tooltip: 'Đặt lại',
                      onPressed: () => setState(() => _likes = 0),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
