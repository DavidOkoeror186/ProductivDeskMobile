import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/models/task.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

/// Shared building blocks for the refurbished screens (design: Dec 2026).

bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// Surface for cards: white in light mode, #1C2020 in dark.
Color cardColor(BuildContext context) => Theme.of(context).colorScheme.surface;

/// Muted fill for chips, stat tiles and segmented controls.
Color chipFill(BuildContext context) => Theme.of(context).colorScheme.surfaceContainerHighest;

Color ink(BuildContext context) => Theme.of(context).colorScheme.onSurface;
Color muted(BuildContext context) => Theme.of(context).colorScheme.onSurfaceVariant;
Color borderColor(BuildContext context) => Theme.of(context).colorScheme.outline;
Color linkColor(BuildContext context) => isDark(context) ? AppColors.linkDark : AppColors.link;

// ------------------------------------------------------------------- colours

const avatarPalette = [
  Color(0xFF1565C0),
  Color(0xFF8E24AA),
  Color(0xFFB45309),
  Color(0xFFD81B60),
  Color(0xFF5E35B1),
  Color(0xFF00796B),
  Color(0xFF455A64),
  Color(0xFF19807B),
];

/// Stable colour for a person, from their uid.
Color avatarColor(String seed) {
  var h = 0;
  for (final c in seed.codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return avatarPalette[h % avatarPalette.length];
}

/// Colours a group can pick; tasks inherit their group's colour.
const groupPalette = [
  Color(0xFF24A19C),
  Color(0xFF1565C0),
  Color(0xFF8E24AA),
  Color(0xFFB45309),
  Color(0xFFD81B60),
  Color(0xFF5E35B1),
  Color(0xFF00796B),
  Color(0xFF455A64),
];

class TagStyle {
  const TagStyle(this.label, this.fg, this.bg);
  final String label;
  final Color fg;
  final Color bg;
}

const _critical = Color(0xFFC81E1E);
const _high = Color(0xFFC2410C);
const _medium = Color(0xFFA16207);
const _low = Color(0xFF047857);

Color priorityColor(TaskPriority p) => switch (p) {
      TaskPriority.critical => _critical,
      TaskPriority.high => _high,
      TaskPriority.medium => _medium,
      TaskPriority.low => _low,
    };

TagStyle priorityTag(BuildContext context, TaskPriority p) {
  final fg = priorityColor(p);
  final bg = isDark(context)
      ? fg.withValues(alpha: 0.22)
      : switch (p) {
          TaskPriority.critical => const Color(0xFFFDECEC),
          TaskPriority.high => const Color(0xFFFFF0E5),
          TaskPriority.medium => const Color(0xFFFEF6DC),
          TaskPriority.low => const Color(0xFFE3F6EE),
        };
  return TagStyle(p.label, isDark(context) ? Color.lerp(fg, Colors.white, 0.35)! : fg, bg);
}

/// Status tag for a task row: Done, Overdue, else its priority.
TagStyle taskTag(BuildContext context, Task t) {
  if (t.completed) {
    return TagStyle('Done', isDark(context) ? const Color(0xFF6EE7B7) : _low,
        isDark(context) ? _low.withValues(alpha: 0.22) : const Color(0xFFE3F6EE));
  }
  if (t.isOverdue()) {
    return TagStyle('Overdue', isDark(context) ? const Color(0xFFFCA5A5) : _critical,
        isDark(context) ? _critical.withValues(alpha: 0.22) : const Color(0xFFFDECEC));
  }
  return priorityTag(context, t.priority);
}

// --------------------------------------------------------------------- dates

String shortDate(DateTime d) => DateFormat('MMM d').format(d);
String longDate(DateTime d) => DateFormat('EEE, MMM d').format(d);

String dueLabel(DateTime? due, {DateTime? now}) {
  if (due == null) return 'No due date';
  final today = DateUtils.dateOnly(now ?? DateTime.now());
  final days = DateUtils.dateOnly(due).difference(today).inDays;
  if (days < 0) return '${-days} day${days == -1 ? '' : 's'} overdue';
  if (days == 0) return 'Due today';
  if (days == 1) return 'Due tomorrow';
  return '$days days left';
}

String timeAgo(DateTime? t, {DateTime? now}) {
  if (t == null) return 'just now';
  final d = (now ?? DateTime.now()).difference(t);
  if (d.inMinutes < 1) return 'just now';
  if (d.inHours < 1) return '${d.inMinutes}m ago';
  if (d.inDays < 1) return '${d.inHours}h ago';
  if (d.inDays < 7) return '${d.inDays}d ago';
  return shortDate(t);
}

String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}

// ------------------------------------------------------------------- widgets

/// 44px outlined square icon button used in headers.
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({super.key, required this.icon, required this.tooltip, this.onPressed, this.filled = false});
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) => Tooltip(
        message: tooltip,
        child: Material(
          color: filled ? AppColors.button : cardColor(context),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: filled ? BorderSide.none : BorderSide(color: borderColor(context), width: 1.5),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onPressed,
            child: SizedBox.square(
              dimension: 44,
              child: Icon(icon, size: 20, color: filled ? Colors.white : ink(context)),
            ),
          ),
        ),
      );
}

class BackSquareButton extends StatelessWidget {
  const BackSquareButton({super.key, this.icon = LucideIcons.chevronLeft, this.tooltip = 'Back'});
  final IconData icon;
  final String tooltip;

  @override
  Widget build(BuildContext context) =>
      SquareIconButton(icon: icon, tooltip: tooltip, onPressed: () => Navigator.of(context).maybePop());
}

/// Header row: optional leading, a title, optional trailing.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader(
      {super.key, this.leading, required this.title, this.subtitle, this.trailing, this.centered = false});
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final titleWidget = Column(
      crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: centered ? 16 : (leading == null ? 26 : 22),
                fontWeight: FontWeight.w600,
                letterSpacing: centered ? 0 : -0.4,
                color: ink(context))),
        if (subtitle != null)
          Text(subtitle!,
              maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: muted(context))),
      ],
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Expanded(child: centered ? Center(child: titleWidget) : titleWidget),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!] else if (centered && leading != null)
            const SizedBox(width: 56),
        ],
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  const AppCard(
      {super.key, required this.child, this.padding = const EdgeInsets.all(16), this.radius = 20, this.onTap});
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    return Material(
      color: cardColor(context),
      borderRadius: BorderRadius.circular(radius),
      shadowColor: AppColors.ink.withValues(alpha: 0.12),
      elevation: isDark(context) ? 0 : 0.6,
      child:
          onTap == null ? content : InkWell(borderRadius: BorderRadius.circular(radius), onTap: onTap, child: content),
    );
  }
}

class Tag extends StatelessWidget {
  const Tag(this.style, {super.key, this.small = false});
  final TagStyle style;
  final bool small;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: small ? 8 : 10, vertical: small ? 3 : 5),
        decoration: BoxDecoration(color: style.bg, borderRadius: BorderRadius.circular(999)),
        child: Text(style.label,
            style: TextStyle(fontSize: small ? 10 : 11, fontWeight: FontWeight.w600, color: style.fg)),
      );
}

/// Teal "brand" pill (group name, Owner badge).
TagStyle brandTag(BuildContext context, String label) => TagStyle(
    label, linkColor(context), isDark(context) ? AppColors.primary.withValues(alpha: 0.2) : AppColors.tintLight);

class Avatar extends StatelessWidget {
  const Avatar({super.key, required this.name, required this.seed, this.size = 40, this.ring});
  final String name;
  final String seed;
  final double size;
  final Color? ring;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: avatarColor(seed),
          shape: BoxShape.circle,
          border: ring == null ? null : Border.all(color: ring!, width: 2),
        ),
        child: Text(initialsOf(name),
            style: TextStyle(fontSize: size * 0.34, fontWeight: FontWeight.w600, color: Colors.white)),
      );
}

/// Overlapping avatars with an optional "+N".
class AvatarStack extends StatelessWidget {
  const AvatarStack({super.key, required this.people, this.size = 28, this.max = 3, this.ring});
  final List<({String name, String seed})> people;
  final double size;
  final int max;
  final Color? ring;

  @override
  Widget build(BuildContext context) {
    final shown = people.take(max).toList();
    final extra = people.length - shown.length;
    final step = size * 0.78;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: shown.isEmpty ? 0 : step * (shown.length - 1) + size,
          height: size,
          child: Stack(children: [
            for (var i = 0; i < shown.length; i++)
              Positioned(
                left: i * step,
                child: Avatar(name: shown[i].name, seed: shown[i].seed, size: size, ring: ring ?? cardColor(context)),
              ),
          ]),
        ),
        if (extra > 0) ...[
          const SizedBox(width: 6),
          Text('+$extra', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: ink(context))),
        ],
      ],
    );
  }
}

/// Rounded-square initials tile for a group.
class GroupBadge extends StatelessWidget {
  const GroupBadge({super.key, required this.name, required this.color, this.size = 46});
  final String name;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(size * 0.3)),
        child: Text(initialsOf(name),
            style: TextStyle(fontSize: size * 0.35, fontWeight: FontWeight.w600, color: Colors.white)),
      );
}

class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.hint, required this.onChanged});
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 50,
        child: TextField(
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          style: const TextStyle(fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: const Icon(LucideIcons.search, size: 20),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      );
}

/// Pill filter chips ("All · 4", "Owner · 2"...).
class FilterChips<T> extends StatelessWidget {
  const FilterChips({super.key, required this.options, required this.selected, required this.onSelected});
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (value, label) in options) ...[
              _Chip(
                label: label,
                selected: value == selected,
                onTap: () => onSelected(value),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
      );
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = isDark(context);
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? (dark ? AppColors.inkDark : AppColors.ink) : cardColor(context),
        shape: StadiumBorder(side: selected ? BorderSide.none : BorderSide(color: borderColor(context), width: 1.5)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            child: Text(label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? (dark ? AppColors.ink : AppColors.backgroundLight) : muted(context),
                )),
          ),
        ),
      ),
    );
  }
}

/// iOS-style segmented control (group tabs, theme picker labels).
class Segmented<T> extends StatelessWidget {
  const Segmented({super.key, required this.options, required this.selected, required this.onSelected});
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: chipFill(context), borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            for (final (value, label) in options)
              Expanded(
                child: GestureDetector(
                  onTap: () => onSelected(value),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: value == selected ? cardColor(context) : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                      boxShadow: value == selected && !isDark(context)
                          ? [
                              BoxShadow(
                                  color: AppColors.ink.withValues(alpha: 0.1),
                                  blurRadius: 3,
                                  offset: const Offset(0, 1))
                            ]
                          : null,
                    ),
                    child: Text(label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: value == selected ? FontWeight.w600 : FontWeight.w500,
                          color: value == selected ? ink(context) : muted(context),
                        )),
                  ),
                ),
              ),
          ],
        ),
      );
}

/// Small number-over-label tile (Active / Completed / Overdue).
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.value, required this.label, this.color});
  final String value;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(color: chipFill(context), borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    // Brand reds and greens are too dark on the dark surface; lift them.
                    color: color == null
                        ? ink(context)
                        : (isDark(context) ? Color.lerp(color, Colors.white, 0.4) : color))),
            Text(label, style: TextStyle(fontSize: 11, color: muted(context))),
          ],
        ),
      );
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.color});
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8, left: 2),
        child: Text(text.toUpperCase(),
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: color ?? muted(context))),
      );
}

/// Grouped settings-style row inside an [AppCard].
class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    this.onTap,
    this.destructive = false,
    this.showDivider = true,
  });
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? const Color(0xFFC81E1E) : ink(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 62),
        decoration: BoxDecoration(
          border: showDivider ? Border(bottom: BorderSide(color: borderColor(context))) : null,
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: destructive ? const Color(0xFFC81E1E).withValues(alpha: 0.1) : chipFill(context),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: color)),
                  if (subtitle != null) Text(subtitle!, style: TextStyle(fontSize: 12, color: muted(context))),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              Icon(LucideIcons.chevronRight, size: 18, color: destructive ? color : muted(context)),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message, this.action});
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isDark(context) ? AppColors.primary.withValues(alpha: 0.18) : AppColors.tintLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: linkColor(context), size: 28),
            ),
            const SizedBox(height: 16),
            Text(title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: ink(context))),
            const SizedBox(height: 6),
            Text(message,
                textAlign: TextAlign.center, style: TextStyle(fontSize: 14, height: 1.5, color: muted(context))),
            if (action != null) ...[const SizedBox(height: 20), action!],
          ],
        ),
      );
}

/// Shows a loading spinner or an error message for an AsyncValue.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({super.key, required this.value, required this.builder});
  final AsyncValue<T> value;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) => value.when(
        skipLoadingOnReload: true,
        loading: () => const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator())),
        error: (e, _) =>
            EmptyState(icon: LucideIcons.cloudOff, title: 'Couldn\'t load this', message: friendlyError(e)),
        data: builder,
      );
}

String friendlyError(Object e) {
  final s = e.toString();
  if (s.contains('permission-denied')) return 'You don\'t have access to this.';
  if (s.contains('unavailable') || s.contains('network')) return 'No connection. Check your internet and try again.';
  if (s.contains('failed-precondition')) return 'The database is still getting ready. Try again in a minute.';
  return 'Something went wrong. Please try again.';
}

/// Fixed bottom bar holding the screen's main button.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.fromLTRB(24, 14, 24, 14 + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: cardColor(context),
          border: Border(top: BorderSide(color: borderColor(context))),
        ),
        child: child,
      );
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Two-button confirmation dialog in the design's style.
Future<bool> confirmDialog(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Cancel',
  bool destructive = true,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 32),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: destructive ? const Color(0xFFFDECEC) : AppColors.tintLight,
              child: Icon(icon, color: destructive ? const Color(0xFFC81E1E) : AppColors.link, size: 26),
            ),
            const SizedBox(height: 14),
            Text(title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: ink(context))),
            const SizedBox(height: 10),
            Text(message,
                textAlign: TextAlign.center, style: TextStyle(fontSize: 14, height: 1.55, color: muted(context))),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(cancelLabel),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: destructive ? AppColors.danger : AppColors.button,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(confirmLabel),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  return ok == true;
}

Future<T?> push<T>(BuildContext context, Widget screen) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => screen));

/// Borderless input for text that sits directly inside a card. Unlike
/// InputDecoration.collapsed, it also clears the theme's enabled/focused borders.
InputDecoration bareInput(String hint, {TextStyle? hintStyle}) => InputDecoration(
      hintText: hint,
      hintStyle: hintStyle,
      isDense: true,
      filled: false,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
    );
