import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_first_app/models/companion_models.dart';

/// Home screen where users select companion type
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Companion'),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Header section
              Column(
                children: [
                  Text('💬', style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 16),
                  Text(
                    'Who would you like\nto talk to?',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Pick a companion that matches your vibe',
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
              // Companion buttons
              Column(
                children: [
                  _CompanionButton(
                    title: '👯 Best Friend',
                    subtitle: 'Casual, funny, and supportive',
                    relationshipType: RelationshipType.bestFriend,
                    onTap: () =>
                        _navigateToChat(context, RelationshipType.bestFriend),
                  ),
                  const SizedBox(height: 16),
                  _CompanionButton(
                    title: '💙 Boyfriend',
                    subtitle: 'Sweet, caring, and protective',
                    relationshipType: RelationshipType.boyfriend,
                    onTap: () =>
                        _navigateToChat(context, RelationshipType.boyfriend),
                  ),
                  const SizedBox(height: 16),
                  _CompanionButton(
                    title: '💗 Girlfriend',
                    subtitle: 'Warm, expressive, and affectionate',
                    relationshipType: RelationshipType.girlfriend,
                    onTap: () =>
                        _navigateToChat(context, RelationshipType.girlfriend),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToChat(BuildContext context, RelationshipType type) {
    context.go('/chat/${type.name}');
  }
}

/// Individual companion selection button
class _CompanionButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final RelationshipType relationshipType;
  final VoidCallback onTap;

  const _CompanionButton({
    required this.title,
    required this.subtitle,
    required this.relationshipType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple.shade50, Colors.deepPurple.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.deepPurple.shade300, width: 2),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
