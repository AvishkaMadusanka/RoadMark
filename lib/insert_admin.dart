import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final adminRef = FirebaseDatabase.instance.ref().child('admins');
  final now = DateTime.now().toIso8601String();

  await adminRef.child('roadmark_super_admin').set({
    'id': 'roadmark_super_admin',
    'firstName': 'RoadMarkAdmin',
    'lastName': 'System',
    'email': 'admin@roadmark.com',
    'password': 'RoadMark@0618\$admin',
    'role': 'super_admin',
    'isActive': 1,
    'createdAt': now,
    'lastLogin': null,
  });

  print('Super admin created in Firebase Realtime Database.');
}
