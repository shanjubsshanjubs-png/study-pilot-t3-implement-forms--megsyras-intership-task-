import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/empty_state.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Assistant')),
      body: const Column(
        children: [
          Expanded(
            child: EmptyState(
              icon: Icons.auto_awesome,
              title: 'Assistant coming soon',
              message: 'AI planning help gets connected in T6.',
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: TextField(
              enabled: false,
              decoration: InputDecoration(
                hintText: 'Ask anything about your studies...',
                filled: true,
                suffixIcon: Icon(Icons.send),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
