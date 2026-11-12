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
    apiKey: 'AIzaSyAXBoeDAV7elI1p0mHv7FA_VNK2oUC8bhs',
    appId: '1:112632443979:web:9e09814fa95b5c5b7549ce',
    messagingSenderId: '112632443979',
    projectId: 'money-drop-708cf',
    authDomain: 'money-drop-708cf.firebaseapp.com',
    storageBucket: 'money-drop-708cf.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyADhD5wRLAaBiQTGCS0_9t2xYFOMbDgomg',
    appId: '1:112632443979:android:785e2dc3054cfb3f7549ce',
    messagingSenderId: '112632443979',
    projectId: 'money-drop-708cf',
    storageBucket: 'money-drop-708cf.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCD5a9ROgJRxYJjEZNtuHGZBNe6CTl-EJs',
    appId: '1:112632443979:ios:e644fcefcae6a3f07549ce',
    messagingSenderId: '112632443979',
    projectId: 'money-drop-708cf',
    storageBucket: 'money-drop-708cf.firebasestorage.app',
    iosBundleId: 'com.supphanan.moneydrop',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCD5a9ROgJRxYJjEZNtuHGZBNe6CTl-EJs',
    appId: '1:112632443979:ios:1fbf43bb5a977ce87549ce',
    messagingSenderId: '112632443979',
    projectId: 'money-drop-708cf',
    storageBucket: 'money-drop-708cf.firebasestorage.app',
    iosBundleId: 'com.example.moneyDrop',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAXBoeDAV7elI1p0mHv7FA_VNK2oUC8bhs',
    appId: '1:112632443979:web:f875ba5d9d193b617549ce',
    messagingSenderId: '112632443979',
    projectId: 'money-drop-708cf',
    authDomain: 'money-drop-708cf.firebaseapp.com',
    storageBucket: 'money-drop-708cf.firebasestorage.app',
  );
}
