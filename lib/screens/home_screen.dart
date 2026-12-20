import 'package:flutter/material.dart';
import '../widgets/section_heading.dart';
import '../widgets/feature_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenDetails});
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Discover', style: TextStyle(fontWeight: FontWeight.w900)), actions: const [Padding(padding: EdgeInsets.only(right: 18), child: CircleAvatar(child: Icon(Icons.person))) ]),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final columns = width >= 900 ? 3 : width >= 560 ? 2 : 2;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1050),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good morning, Aishwarya 👋', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Text('Find something inspiring today.', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      const SizedBox(height: 22),
                      TextField(
                        decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search ideas, topics and more'),
                      ),
                      const SizedBox(height: 26),
                      const SectionHeading(title: 'Explore categories', action: 'See all'),
                      const SizedBox(height: 14),
                      GridView.count(
                        crossAxisCount: columns,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: width < 380 ? 1.08 : 1.25,
                        children: [
                          FeatureCard(title: 'Creative', subtitle: 'Ideas & inspiration', icon: Icons.palette_outlined, color: const Color(0xFF8B5CF6), onTap: onOpenDetails),
                          FeatureCard(title: 'Technology', subtitle: 'Tools & trends', icon: Icons.auto_awesome_outlined, color: const Color(0xFF0EA5E9), onTap: onOpenDetails),
                          FeatureCard(title: 'Lifestyle', subtitle: 'Everyday stories', icon: Icons.spa_outlined, color: const Color(0xFF10B981), onTap: onOpenDetails),
                          FeatureCard(title: 'Learning', subtitle: 'Grow your skills', icon: Icons.school_outlined, color: const Color(0xFFF59E0B), onTap: onOpenDetails),
                        ],
                      ),
                      const SizedBox(height: 26),
                      const SectionHeading(title: 'Featured today'),
                      const SizedBox(height: 14),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: onOpenDetails,
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              children: [
                                Container(width: 82, height: 82, decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(18)), child: Icon(Icons.lightbulb_outline, size: 40, color: theme.colorScheme.primary)),
                                const SizedBox(width: 16),
                                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Small ideas, big impact', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)), SizedBox(height: 6), Text('Explore how tiny creative habits can shape your day.') ])),
                                const Icon(Icons.arrow_forward_ios, size: 16),
                              ],
                            ),
                          ),
                        ),
                      ),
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
