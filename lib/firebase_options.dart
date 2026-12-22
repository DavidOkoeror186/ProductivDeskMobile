import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('ProductivDesk does not support the web.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'ProductivDesk only supports Android and iOS.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAniteKUBN5eRgkeR3jo2VC1-KEvTLDfcY',
    appId: '1:485937017747:android:3f456ae63a164080a66e66',
    messagingSenderId: '485937017747',
    projectId: 'productivdesk',
    storageBucket: 'productivdesk.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD_AMvPUqKJP-5eabWpVXsroPUBAifN5oo',
    appId: '1:485937017747:ios:38148c4806694256a66e66',
    messagingSenderId: '485937017747',
    projectId: 'productivdesk',
    storageBucket: 'productivdesk.firebasestorage.app',
    iosBundleId: 'dev.davidokoeror.productivdesk',
  );
}
