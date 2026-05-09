import 'package:flutter/material.dart';

import '../../widgets/common/empty_state_panel.dart';
import '../../widgets/common/section_header.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
      children: const [
        SectionHeader(
          title: 'Conversations',
          subtitle: 'Negotiate exchanges, coordinate meetups, and keep the tone warm',
        ),
        SizedBox(height: 14),
        EmptyStatePanel(
          icon: Icons.chat_bubble_outline_rounded,
          title: 'Your exchange inbox is still quiet',
          message:
              'Once someone requests a book or starts a swap conversation, it will show up here with read-state and coordination details.',
        ),
        SizedBox(height: 16),
        EmptyStatePanel(
          icon: Icons.shield_outlined,
          title: 'Safety note',
          message:
              'This screen is ready for the real-time Firestore chat layer next, including meetup context, image sharing, and read receipts.',
        ),
      ],
    );
  }
}
