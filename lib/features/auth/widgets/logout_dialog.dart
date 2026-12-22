import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

/// "Log out?" confirmation from the design. Signing out needs no navigation:
/// the AuthGate pops everything and shows the login screen.
Future<void> showLogoutDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      final scheme = Theme.of(context).colorScheme;
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFFFDECEC),
                child: Icon(LucideIcons.logOut, color: Color(0xFFC81E1E), size: 26),
              ),
              const SizedBox(height: 14),
              Text('Log out?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: scheme.onSurface)),
              const SizedBox(height: 14),
              Text('You can always sign back in later. Your groups and tasks will be here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.55, color: scheme.onSurfaceVariant)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Log out'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  if (confirmed == true && context.mounted) {
    await ProviderScope.containerOf(context, listen: false).read(authRepositoryProvider).signOut();
  }
}
