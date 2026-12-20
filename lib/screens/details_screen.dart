import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Item details', style: TextStyle(fontWeight: FontWeight.w900))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFB8B9FF), Color(0xFF5556D8)]),
                  ),
                  child: const Icon(Icons.lightbulb_rounded, size: 92, color: Colors.white),
                ),
                const SizedBox(height: 24),
                Text('Small ideas, big impact', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Row(children: [Icon(Icons.schedule, size: 17, color: theme.colorScheme.onSurfaceVariant), const SizedBox(width: 6), Text('5 min read  •  Inspiration', style: TextStyle(color: theme.colorScheme.onSurfaceVariant))]),
                const SizedBox(height: 22),
                Text('Great experiences often begin with a simple idea. Give yourself room to explore, experiment and learn from each small step.', style: theme.textTheme.bodyLarge?.copyWith(height: 1.65)),
                const SizedBox(height: 16),
                Text('Make space for curiosity', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text('Collect ideas that interest you, try one small change at a time, and reflect on what works. Consistency makes progress easier to see.', style: theme.textTheme.bodyLarge?.copyWith(height: 1.65)),
                const SizedBox(height: 24),
                FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.bookmark_border), label: const Text('Save for later')),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
