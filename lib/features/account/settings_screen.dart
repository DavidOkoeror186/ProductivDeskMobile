import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/enums/app_theme.dart';
import 'package:productiv_mobile/features/account/account_screen.dart';
import 'package:productiv_mobile/features/account/security_screen.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final current = switch (mode) {
      ThemeMode.light => AppThemeMode.light,
      ThemeMode.dark => AppThemeMode.dark,
      ThemeMode.system => AppThemeMode.system,
    };
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: [
            const ScreenHeader(leading: BackSquareButton(), title: 'Settings'),
            const SizedBox(height: 20),
            const SectionLabel('Appearance'),
            Row(
              children: [
                for (final (i, (m, label, icon)) in const [
                  (AppThemeMode.light, 'Light', LucideIcons.sun),
                  (AppThemeMode.dark, 'Dark', LucideIcons.moon),
                  (AppThemeMode.system, 'System', LucideIcons.smartphone),
                ].indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _ThemeCard(
                      label: label,
                      icon: icon,
                      selected: current == m,
                      onTap: () => ref.read(themeModeProvider.notifier).setTheme(m),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
            const SectionLabel('Notifications'),
            const AppCard(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              child: ListRow(
                title: 'Push notifications',
                subtitle: 'Coming soon',
                icon: LucideIcons.bell,
                showDivider: false,
                trailing: Switch(value: false, onChanged: null),
              ),
            ),
            const SizedBox(height: 24),
            const SectionLabel('Account'),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              child: ListRow(
                title: 'Security',
                subtitle: 'Change your password',
                icon: LucideIcons.shieldCheck,
                showDivider: false,
                onTap: () => push(context, const SecurityScreen()),
              ),
            ),
            const SizedBox(height: 32),
            Text('ProductivDesk $appVersion',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: muted(context))),
          ],
        ),
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({required this.label, required this.icon, required this.selected, required this.onTap});
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: selected
                  ? (isDark(context) ? AppColors.primary.withValues(alpha: 0.14) : AppColors.tintLight)
                  : cardColor(context),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: selected ? AppColors.primary : borderColor(context), width: selected ? 2 : 1),
            ),
            child: Column(
              children: [
                Icon(icon, size: 22, color: selected ? linkColor(context) : muted(context)),
                const SizedBox(height: 8),
                Text(label,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: selected ? linkColor(context) : ink(context))),
              ],
            ),
          ),
        ),
      );
}
