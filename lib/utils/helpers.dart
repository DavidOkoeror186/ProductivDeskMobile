import 'dart:io';
import 'dart:math';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:productiv_mobile/theme/appcolors.dart';
import 'package:productiv_mobile/widget/textbutton.dart';

class HelperFunctions {
  static bool isDarkMode(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark;
  }
}

String toSentenceCase(String text) {
  if (text.isEmpty) return text;
  final trimmed = text.trim().toLowerCase();
  final firstChar = trimmed[0].toUpperCase();
  final rest = trimmed.substring(1);
  return '$firstChar$rest';

  
}

Future<String> uploadGroupIcon(XFile imageFile, String groupId) async {
  final storage = FirebaseStorage.instance;

  try {
    final file = File(imageFile.path);
    final storageRef = storage.ref().child('groupIcons/$groupId.jpg');

    final uploadTask = await storageRef.putFile(file);
    final downloadUrl = await uploadTask.ref.getDownloadURL();

    return downloadUrl;
  } catch (e) {
    print('Error uploading group icon: $e');
    rethrow;
  }
}


class AppSnackbar {
  static void show(BuildContext context, String message,
      {bool undo = false, VoidCallback? onPressed, Color? color, title = ""}) {
    final dark = HelperFunctions.isDarkMode(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: undo == true
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(message,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(
                            color: dark
                                ? AppColors.backgroundDark
                                : AppColors.backgroundLight,
                          )),
                  AppTextButton(
                    onPressed: onPressed,
                    title: title == "" ? "UNDO" : title,
                    darkColor: AppColors.primaryDark,
                    lightColor: AppColors.primary,
                  )
                ],
              )
            : Text(message,
                style: Theme.of(context).primaryTextTheme.titleMedium?.copyWith(
                      color: dark
                          ? AppColors.backgroundDark
                          : AppColors.backgroundLight,
                    )),
        dismissDirection: DismissDirection.horizontal,
        behavior: SnackBarBehavior.floating,
        duration: undo == true
            ? const Duration(milliseconds: 3000)
            : const Duration(milliseconds: 2000),
        backgroundColor: color ??
            (dark ? AppColors.backgroundLight : AppColors.backgroundDark)));
  }
}

String getInitials(String name) {
  List<String> parts = name.trim().split(" ");
  if (parts.length == 1) return parts[0][0].toUpperCase();
  if (parts.length == 2) {
    return parts[0][0].toUpperCase() + parts[1][0].toUpperCase();
  }
  if (parts.length == 3) {
    return parts[0][0].toUpperCase() +
        parts[1][0].toUpperCase() +
        parts[2][0].toUpperCase();
  }
  return '';
}

String generateGroupCode() {
  final random = Random.secure();

  String getTwoDigits() {
    return random.nextInt(100).toString().padLeft(2, '0');
  }

  String getThreeDigits() {
    return random.nextInt(1000).toString().padLeft(3, '0');
  }

  String getLetters(){
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    return String.fromCharCodes(List.generate(2, (_){
      return letters.codeUnitAt(random.nextInt(letters.length));
    }));
  }
  return '${getThreeDigits()} - ${getTwoDigits()} - ${getLetters()}';
}
