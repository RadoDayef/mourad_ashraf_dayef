import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyASIeD4vh75zegnW6HgiQL5TGkv7cSt3nw',
    appId: '1:143244245441:web:8da24b4d80f1ec76c6d740',
    messagingSenderId: '143244245441',
    projectId: 'mourad-ashraf-dayef',
    authDomain: 'mourad-ashraf-dayef.firebaseapp.com',
    storageBucket: 'mourad-ashraf-dayef.firebasestorage.app',
    measurementId: 'G-LXDWMWEEN3',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyACx9uT6CZv2zlGKkOxeINF-o999nK9hhw',
    appId: '1:143244245441:android:6cb080abf63d759dc6d740',
    messagingSenderId: '143244245441',
    projectId: 'mourad-ashraf-dayef',
    storageBucket: 'mourad-ashraf-dayef.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCegqrU81tH6tgBn7f36qaW2hr7ZYDM-Ww',
    appId: '1:143244245441:ios:8ba33c18b567155fc6d740',
    messagingSenderId: '143244245441',
    projectId: 'mourad-ashraf-dayef',
    storageBucket: 'mourad-ashraf-dayef.firebasestorage.app',
    iosBundleId: 'com.mourad.dayef.portfolio',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCegqrU81tH6tgBn7f36qaW2hr7ZYDM-Ww',
    appId: '1:143244245441:ios:c1ce5a6d8ff8cb43c6d740',
    messagingSenderId: '143244245441',
    projectId: 'mourad-ashraf-dayef',
    storageBucket: 'mourad-ashraf-dayef.firebasestorage.app',
    iosBundleId: 'com.example.mouradAshrafDayef',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyASIeD4vh75zegnW6HgiQL5TGkv7cSt3nw',
    appId: '1:143244245441:web:4e28de4a66dd3290c6d740',
    messagingSenderId: '143244245441',
    projectId: 'mourad-ashraf-dayef',
    authDomain: 'mourad-ashraf-dayef.firebaseapp.com',
    storageBucket: 'mourad-ashraf-dayef.firebasestorage.app',
    measurementId: 'G-4LSJ9GHYX5',
  );
}
