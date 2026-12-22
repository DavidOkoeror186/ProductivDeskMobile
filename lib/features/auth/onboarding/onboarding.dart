import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/provider/theme_notifier.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/widget/brand_mark.dart';

class Onboarding extends ConsumerStatefulWidget {
  const Onboarding({super.key});

  @override
  ConsumerState<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends ConsumerState<Onboarding> {
  final _controller = PageController();
  int _page = 0;

  static const _pages = [
    (
      title: 'Welcome to ProductivDesk',
      body: 'Your task companion for groups. Plan work together, see who\'s doing what, and finish on time.',
    ),
    (
      title: 'Share work with a code',
      body: 'Create a group, share its code, and teammates join in seconds. Everyone sees the same tasks.',
    ),
    (
      title: 'Know what\'s yours',
      body: 'Assign tasks to people, set priorities and due dates, and tick off checklists as you go.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // The AuthGate swaps to the login screen once this is set.
  void _finish() => ref.read(onboardingSeenProvider.notifier).markSeen();

  void _next() {
    if (_page == _pages.length - 1) return _finish();
    _controller.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 44,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${_page + 1} of ${_pages.length}',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: scheme.onSurfaceVariant)),
                    if (_page < _pages.length - 1)
                      TextButton(onPressed: _finish, child: const Text('Skip', style: TextStyle(fontSize: 15))),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (context, i) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Expanded(child: _HeroPanel(index: i, dark: dark)),
                      const SizedBox(height: 32),
                      Text(_pages[i].title,
                          style: TextStyle(
                              fontSize: 28,
                              height: 1.25,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                              color: scheme.onSurface)),
                      const SizedBox(height: 12),
                      Text(_pages[i].body,
                          style: TextStyle(fontSize: 15, height: 1.55, color: scheme.onSurfaceVariant)),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < _pages.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(right: 6),
                      width: i == _page ? 24 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == _page ? AppColors.primary : (dark ? AppColors.borderDark : const Color(0xFFC9D5D4)),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _next,
                child: Text(_page == _pages.length - 1 ? 'Get started' : 'Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft teal panel with the mark and floating "task" chips.
class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.index, required this.dark});
  final int index;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final chips = switch (index) {
      0 => [
          const Alignment(-0.85, -0.8),
          const Alignment(0.9, -0.4),
          const Alignment(-0.7, 0.85),
        ],
      1 => [
          const Alignment(0.85, -0.8),
          const Alignment(-0.9, -0.2),
          const Alignment(0.6, 0.85),
        ],
      _ => [
          const Alignment(-0.8, -0.75),
          const Alignment(0.9, 0.1),
          const Alignment(-0.6, 0.85),
        ],
    };
    final contents = switch (index) {
      0 => const [
          _Chip.done('Design review', 'Done · 2 min ago'),
          _Chip.badge('High', 'Due today'),
          _Chip.avatars('3 working on this'),
        ],
      1 => const [
          _Chip.icon(LucideIcons.hash, 'Group code', 'K7P-4QX'),
          _Chip.icon(LucideIcons.users, 'Final-year project', '5 members'),
          _Chip.avatars('Ada joined'),
        ],
      _ => const [
          _Chip.done('Write intro', 'Checklist 3/4'),
          _Chip.badge('Critical', 'Due Fri'),
          _Chip.icon(LucideIcons.user, 'Assigned to you', '2 tasks'),
        ],
    };
    return Container(
      decoration: BoxDecoration(
        color: dark ? AppColors.chipDark : AppColors.tintLight,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Stack(
        children: [
          const Center(child: BrandMark(size: 150)),
          for (var i = 0; i < 3; i++)
            Align(alignment: chips[i], child: Padding(padding: const EdgeInsets.all(16), child: contents[i])),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip.done(this.title, this.subtitle) : kind = 0, icon = null;
  const _Chip.badge(this.title, this.subtitle) : kind = 1, icon = null;
  const _Chip.avatars(this.title) : kind = 2, subtitle = null, icon = null;
  const _Chip.icon(this.icon, this.title, this.subtitle) : kind = 3;

  final int kind;
  final String title;
  final String? subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? AppColors.inkDark : AppColors.ink;
    final muted = dark ? AppColors.mutedDark : AppColors.muted;
    Widget leading;
    switch (kind) {
      case 1:
        leading = Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: const Color(0xFFFFF0E5), borderRadius: BorderRadius.circular(999)),
          child: Text(title,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFC2410C))),
        );
      case 2:
        leading = SizedBox(
          width: 64,
          height: 28,
          child: Stack(children: [
            for (final (i, (t, c)) in const [
              ('AJ', Color(0xFF1565C0)),
              ('EA', Color(0xFF8E24AA)),
              ('TB', Color(0xFFB45309))
            ].indexed)
              Positioned(
                left: i * 18.0,
                child: Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(color: dark ? AppColors.surfaceDark : Colors.white, width: 2),
                  ),
                  child: Text(t, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
          ]),
        );
      default:
        leading = Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(9)),
          child: Icon(kind == 0 ? LucideIcons.check : icon, size: 16, color: Colors.white),
        );
    }
    final texts = kind == 1
        ? [Text(subtitle!, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink))]
        : kind == 2
            ? [Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink))]
            : [
                Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink)),
                Text(subtitle!, style: TextStyle(fontSize: 11, color: muted)),
              ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: dark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.ink.withValues(alpha: 0.10), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: texts),
        ],
      ),
    );
  }
}
