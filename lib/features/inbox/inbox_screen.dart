import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Push notifications are deferred, so the inbox is an honest empty state.
class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key, this.standalone = false});

  /// True when pushed from the bell (shows a back button and its own Scaffold).
  final bool standalone;

  @override
  Widget build(BuildContext context) {
    final body = SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
        children: [
          ScreenHeader(
            leading: standalone ? const BackSquareButton() : null,
            title: 'Inbox',
            subtitle: 'Updates from your groups',
          ),
          const SizedBox(height: 80),
          const EmptyState(
            icon: LucideIcons.bellRing,
            title: 'Notifications are coming soon',
            message: 'You\'ll get updates here when you\'re assigned a task, '
                'a due date is close, or someone joins your group.',
          ),
        ],
      ),
    );
    return standalone ? Scaffold(body: body) : body;
  }
}
