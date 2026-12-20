import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.isDark, required this.onThemeChanged});
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('My profile', style: TextStyle(fontWeight: FontWeight.w900))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            Center(
              child: Column(children: [
                CircleAvatar(radius: 48, backgroundColor: theme.colorScheme.primaryContainer, child: Icon(Icons.person, size: 52, color: theme.colorScheme.primary)),
                const SizedBox(height: 14),
                Text('Aishwarya', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text('Flutter UI Explorer', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(height: 30),
            Card(child: Column(children: [
              ListTile(leading: const Icon(Icons.person_outline), title: const Text('Personal information'), trailing: const Icon(Icons.chevron_right)),
              const Divider(height: 1, indent: 56),
              ListTile(leading: const Icon(Icons.notifications_outlined), title: const Text('Notifications'), trailing: const Icon(Icons.chevron_right)),
              const Divider(height: 1, indent: 56),
              SwitchListTile(secondary: const Icon(Icons.dark_mode_outlined), title: const Text('Dark mode'), value: isDark, onChanged: onThemeChanged),
            ])),
            const SizedBox(height: 18),
            Card(child: const ListTile(leading: Icon(Icons.info_outline), title: Text('About this app'), subtitle: Text('RabTech Academy • Task 03'))),
          ],
        ),
      ),
    );
  }
}
