import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/features/account/account_screen.dart';
import 'package:productiv_mobile/features/groups/groups_screen.dart';
import 'package:productiv_mobile/features/home/home_screen.dart';
import 'package:productiv_mobile/features/inbox/inbox_screen.dart';
import 'package:productiv_mobile/features/tasks/task_form_screen.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

/// Signed-in root: Home · Groups · (+ new task) · Inbox · Account.
class AppShell extends StatefulWidget {
  const AppShell({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _index = widget.initialIndex;

  static const _tabs = [HomeScreen(), GroupsScreen(), InboxScreen(), AccountScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: cardColor(context),
          border: Border(top: BorderSide(color: borderColor(context))),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                _item(0, LucideIcons.house, 'Home'),
                _item(1, LucideIcons.usersRound, 'Groups'),
                Expanded(
                  child: Center(
                    child: Tooltip(
                      message: 'New task',
                      child: Material(
                        color: AppColors.button,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => push(context, const TaskFormScreen()),
                          child: const SizedBox.square(
                            dimension: 52,
                            child: Icon(LucideIcons.plus, color: Colors.white, size: 26),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                _item(2, LucideIcons.inbox, 'Inbox'),
                _item(3, LucideIcons.circleUserRound, 'Account'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(int i, IconData icon, String label) {
    final sel = _index == i;
    final color = sel ? linkColor(context) : muted(context);
    return Expanded(
      child: Semantics(
        button: true,
        selected: sel,
        child: InkWell(
          onTap: () => setState(() => _index = i),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(fontSize: 11, fontWeight: sel ? FontWeight.w600 : FontWeight.w500, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
