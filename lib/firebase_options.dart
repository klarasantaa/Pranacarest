import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    return android;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA5diSifAwNxolqCb79mhLjkJGZ0B8d1EA',
    appId: '1:519146285917:web:abe46624a26885b7a816b4',
    messagingSenderId: '519146285917',
    projectId: 'pranacare-e0117',
    authDomain: 'pranacare-e0117.firebaseapp.com',
    storageBucket: 'pranacare-e0117.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBnYmzKNegnPuXXxmErRMnDe52h_xxFgxE',
    appId: '1:519146285917:android:6c840858ec2602d0a816b4',
    messagingSenderId: '519146285917',
    projectId: 'pranacare-e0117',
    storageBucket: 'pranacare-e0117.firebasestorage.app',
  );
}