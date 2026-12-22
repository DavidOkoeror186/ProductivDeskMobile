import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/account/edit_profile_screen.dart';
import 'package:productiv_mobile/features/account/photo_picker.dart';
import 'package:productiv_mobile/features/account/settings_screen.dart';
import 'package:productiv_mobile/features/auth/widgets/logout_dialog.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

const appVersion = '0.1.0';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final profile = ref.watch(currentUserProfileProvider).valueOrNull;
    final name = profile?.displayName ?? user?.displayName ?? '';
    final tasks = ref.watch(myTasksProvider).valueOrNull ?? const [];
    final groups = ref.watch(myGroupsProvider).valueOrNull ?? const [];
    final done = tasks.where((t) => t.completed).length;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
        children: [
          const ScreenHeader(title: 'Account'),
          const SizedBox(height: 20),
          const Center(child: EditableAvatar()),
          const SizedBox(height: 12),
          Text(name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: ink(context))),
          const SizedBox(height: 2),
          Text(user?.email ?? '', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: muted(context))),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: StatTile(value: '${groups.length}', label: 'Groups')),
              const SizedBox(width: 10),
              Expanded(child: StatTile(value: '${tasks.length}', label: 'Assigned')),
              const SizedBox(width: 10),
              Expanded(child: StatTile(value: '$done', label: 'Completed', color: AppColors.success)),
            ],
          ),
          const SizedBox(height: 24),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Column(
              children: [
                ListRow(
                  title: 'My profile',
                  icon: LucideIcons.user,
                  onTap: () => push(context, const EditProfileScreen()),
                ),
                ListRow(
                  title: 'Settings',
                  icon: LucideIcons.settings,
                  onTap: () => push(context, const SettingsScreen()),
                ),
                ListRow(
                  title: 'About ProductivDesk',
                  icon: LucideIcons.info,
                  showDivider: false,
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'ProductivDesk',
                    applicationVersion: appVersion,
                    applicationLegalese: 'Plan and track group work together.',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: ListRow(
              title: 'Log out',
              icon: LucideIcons.logOut,
              destructive: true,
              showDivider: false,
              onTap: () => showLogoutDialog(context),
            ),
          ),
        ],
      ),
    );
  }
}
