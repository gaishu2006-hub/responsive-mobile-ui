import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxHeight < 650;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: compact ? 150 : 210,
                        width: compact ? 150 : 210,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFF7778F4), Color(0xFF4445C8)]),
                          borderRadius: BorderRadius.circular(48),
                        ),
                        child: const Icon(Icons.widgets_rounded, color: Colors.white, size: 86),
                      ),
                      const SizedBox(height: 34),
                      Text('Design beyond limits', textAlign: TextAlign.center, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 12),
                      Text('A thoughtful space for ideas, inspiration and better everyday experiences.', textAlign: TextAlign.center, style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.5)),
                      const SizedBox(height: 34),
                      SizedBox(width: double.infinity, child: FilledButton(onPressed: onContinue, style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 17)), child: const Text('Get started'))),
                      const SizedBox(height: 14),
                      Text('TASK 03 • FLUTTER UI', style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 2, color: theme.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
