import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void testFirebase() {
  Firebase.initializeApp();
  FirebaseAuth.instance;
}