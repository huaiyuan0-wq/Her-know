import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCi54UyF0naDarqIdrAGkohsLlLIGKRL6c",
            authDomain: "herapp-3c3b7.firebaseapp.com",
            projectId: "herapp-3c3b7",
            storageBucket: "herapp-3c3b7.firebasestorage.app",
            messagingSenderId: "396417186543",
            appId: "1:396417186543:web:694fb7eb5947b70439791a",
            measurementId: "G-8SSGLZ2KSJ"));
  } else {
    await Firebase.initializeApp();
  }
}
