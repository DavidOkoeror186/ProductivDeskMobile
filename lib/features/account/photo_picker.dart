import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:productiv_mobile/data/providers.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/ui/common.dart';

Future<Uint8List?> pickPhoto(BuildContext context, ImageSource source) async {
  try {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.front,
    );
    if (file == null) return null;
    return await file.readAsBytes();
  } on PlatformException catch (e) {
    if (!context.mounted) return null;
    final denied = e.code.contains('access_denied');
    showSnack(
      context,
      denied
          ? 'ProductivDesk needs permission. You can allow it in Settings.'
          : source == ImageSource.camera
              ? 'The camera isn\'t available on this device.'
              : 'Couldn\'t open your photos.',
    );
    return null;
  }
}

Future<ImageSource?> choosePhotoSource(BuildContext context, {VoidCallback? onRemove}) =>
    showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      backgroundColor: cardColor(context),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Profile photo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: ink(context))),
              const SizedBox(height: 8),
              ListRow(
                title: 'Take a photo',
                icon: LucideIcons.camera,
                onTap: () => Navigator.of(context).pop(ImageSource.camera),
              ),
              ListRow(
                title: 'Choose from gallery',
                icon: LucideIcons.image,
                showDivider: onRemove != null,
                onTap: () => Navigator.of(context).pop(ImageSource.gallery),
              ),
              if (onRemove != null)
                ListRow(
                  title: 'Remove photo',
                  icon: LucideIcons.trash2,
                  destructive: true,
                  showDivider: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    onRemove();
                  },
                ),
            ],
          ),
        ),
      ),
    );

class EditableAvatar extends ConsumerStatefulWidget {
  const EditableAvatar({super.key, this.size = 88});
  final double size;

  @override
  ConsumerState<EditableAvatar> createState() => _EditableAvatarState();
}

class _EditableAvatarState extends ConsumerState<EditableAvatar> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action, String done) async {
    setState(() => _busy = true);
    try {
      await action();
      if (mounted) showSnack(context, done);
    } catch (e) {
      if (mounted) showSnack(context, 'Couldn\'t update your photo. Check your connection and try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _change(bool hasPhoto) async {
    final repo = ref.read(photoRepositoryProvider);
    final source = await choosePhotoSource(
      context,
      onRemove: hasPhoto ? () => _run(repo.removeAvatar, 'Photo removed') : null,
    );
    if (source == null || !mounted) return;
    final bytes = await pickPhoto(context, source);
    if (bytes == null || !mounted) return;
    await _run(() => repo.uploadAvatar(bytes), 'Photo updated');
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).valueOrNull;
    final profile = ref.watch(currentUserProfileProvider).valueOrNull;
    final name = profile?.displayName ?? user?.displayName ?? '';
    final photo = profile?.photoUrl;
    final size = widget.size;
    return Semantics(
      button: true,
      label: photo == null ? 'Add profile photo' : 'Change profile photo',
      child: GestureDetector(
        onTap: _busy ? null : () => _change(photo != null),
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            children: [
              Avatar(name: name.isEmpty ? '?' : name, seed: user?.uid ?? '', photoUrl: photo, size: size),
              if (_busy)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
                    child: Center(
                      child: SizedBox.square(
                        dimension: size * 0.3,
                        child: const CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: size * 0.34,
                  height: size * 0.34,
                  decoration: BoxDecoration(
                    color: AppColors.button,
                    shape: BoxShape.circle,
                    border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 3),
                  ),
                  child: Icon(LucideIcons.camera, color: Colors.white, size: size * 0.16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
