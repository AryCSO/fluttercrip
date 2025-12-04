import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDpUwBR4Xc8FjhQWCwswq5d-bZR3ibZZrk',
    appId: '1:841610916566:web:437badee0cff5f08ca0f77',
    messagingSenderId: '841610916566',
    projectId: 'fluttercrip-3c225',
    authDomain: 'fluttercrip-3c225.firebaseapp.com',
    storageBucket: 'fluttercrip-3c225.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAAHk3OVVhUxb68wy9oGDEBvMpcaiY77-Q',
    appId: '1:841610916566:android:9774673079db8f49ca0f77',
    messagingSenderId: '841610916566',
    projectId: 'fluttercrip-3c225',
    storageBucket: 'fluttercrip-3c225.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBZAm_bWVGyFqF9_LRLYkfmB7DrliTG5kY',
    appId: '1:841610916566:ios:cf7f6ec7062affe4ca0f77',
    messagingSenderId: '841610916566',
    projectId: 'fluttercrip-3c225',
    storageBucket: 'fluttercrip-3c225.firebasestorage.app',
    iosBundleId: 'com.example.flutterCripto',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBZAm_bWVGyFqF9_LRLYkfmB7DrliTG5kY',
    appId: '1:841610916566:ios:cf7f6ec7062affe4ca0f77',
    messagingSenderId: '841610916566',
    projectId: 'fluttercrip-3c225',
    storageBucket: 'fluttercrip-3c225.firebasestorage.app',
    iosBundleId: 'com.example.flutterCripto',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDpUwBR4Xc8FjhQWCwswq5d-bZR3ibZZrk',
    appId: '1:841610916566:web:e2805af39b3ecae4ca0f77',
    messagingSenderId: '841610916566',
    projectId: 'fluttercrip-3c225',
    authDomain: 'fluttercrip-3c225.firebaseapp.com',
    storageBucket: 'fluttercrip-3c225.firebasestorage.app',
  );

}