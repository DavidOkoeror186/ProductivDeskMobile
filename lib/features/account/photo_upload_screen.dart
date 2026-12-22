import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/features/account/photo_picker.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

class PhotoUploadScreen extends ConsumerStatefulWidget {
  const PhotoUploadScreen({super.key});

  @override
  ConsumerState<PhotoUploadScreen> createState() => _PhotoUploadScreenState();
}

class _PhotoUploadScreenState extends ConsumerState<PhotoUploadScreen> {
  Uint8List? _bytes;
  bool _saving = false;

  void _done() => ref.read(photoStepPendingProvider.notifier).state = false;

  Future<void> _pick(ImageSource source) async {
    final bytes = await pickPhoto(context, source);
    if (bytes != null && mounted) setState(() => _bytes = bytes);
  }

  Future<void> _finish() async {
    if (_bytes == null) return _done();
    setState(() => _saving = true);
    try {
      await ref.read(photoRepositoryProvider).uploadAvatar(_bytes!);
      _done();
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showSnack(context, 'Couldn\'t upload your photo. You can add it later in Account.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(currentUserProfileProvider).valueOrNull?.displayName ??
        ref.watch(authStateProvider).valueOrNull?.displayName ??
        '';
    final tint = isDark(context) ? AppColors.primary.withValues(alpha: 0.14) : AppColors.tintLight;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: _saving ? null : _done, child: const Text('Skip')),
              ),
              const SizedBox(height: 20),
              Text('Add a profile photo',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, letterSpacing: -0.5, color: ink(context))),
              const SizedBox(height: 8),
              Text('A clear, friendly photo helps your group know who\'s working on what.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.55, color: muted(context))),
              const SizedBox(height: 40),
              Center(
                child: SizedBox.square(
                  dimension: 180,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: _bytes != null
                            ? ClipOval(child: Image.memory(_bytes!, fit: BoxFit.cover))
                            : CustomPaint(
                                painter: _DashedCircle(color: AppColors.primary),
                                child: Container(
                                  margin: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(LucideIcons.user, size: 40, color: linkColor(context)),
                                      const SizedBox(height: 6),
                                      Text(initialsOf(name),
                                          style: TextStyle(
                                              fontSize: 13, fontWeight: FontWeight.w600, color: linkColor(context))),
                                    ],
                                  ),
                                ),
                              ),
                      ),
                      Positioned(
                        right: 6,
                        bottom: 6,
                        child: Material(
                          color: AppColors.button,
                          shape: CircleBorder(
                              side: BorderSide(color: Theme.of(context).scaffoldBackgroundColor, width: 4)),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: _saving
                                ? null
                                : () async {
                                    final source = await choosePhotoSource(context);
                                    if (source != null) await _pick(source);
                                  },
                            child: SizedBox.square(
                              dimension: 48,
                              child: Icon(_bytes == null ? LucideIcons.plus : LucideIcons.pencil,
                                  color: Colors.white, size: 20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: _SourceTile(
                      icon: LucideIcons.camera,
                      label: 'Take a photo',
                      onTap: _saving ? null : () => _pick(ImageSource.camera),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SourceTile(
                      icon: LucideIcons.image,
                      label: 'Choose from gallery',
                      onTap: _saving ? null : () => _pick(ImageSource.gallery),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              FilledButton(
                onPressed: _saving ? null : _finish,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : const Text('Finish sign-up'),
              ),
              const SizedBox(height: 14),
              Text('You can change this later in Account.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: muted(context))),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: cardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: borderColor(context), width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: SizedBox(
            height: 88,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 24, color: linkColor(context)),
                const SizedBox(height: 8),
                Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: ink(context))),
              ],
            ),
          ),
        ),
      );
}

class _DashedCircle extends CustomPainter {
  _DashedCircle({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final rect = Offset.zero & size;
    const dashes = 48;
    const sweep = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect.deflate(1), i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCircle old) => old.color != color;
}
