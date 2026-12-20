
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;

  const email = 'test@4times4health.com';
  const password = 'TestUser123!';
  const name = 'Test User';

  // 1. Create the dummy authentication account.
  UserCredential credential;

  try {
    credential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    if (e.code == 'email-already-in-use') {
      credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } else {
      rethrow;
    }
  }

  final userId = credential.user!.uid;

  print('Created/signed in dummy user: $userId');

  // 2. Create the user profile.
  await db.collection('users').doc(userId).set({
    'name': name,
    'email': email,
    'photoUrl': null,
    'createdAt': FieldValue.serverTimestamp(),
    'timezone': 'Pacific/Auckland',

    'location': {
      'latitude': -43.5321,
      'longitude': 172.6362,
      'lastUpdated': FieldValue.serverTimestamp(),
    },

    'programme': {
      'startDate': Timestamp.fromDate(DateTime(2026, 12, 1)),
      'currentDay': 20,
      'isStarted': true,
      'isCompleted': false,
    },
  });

  // 3. Create three sample completion records.
  final completions = [
    {
      'practiceId': 'morning',
      'completed': true,
      'date': '2026-12-20',
    },
    {
      'practiceId': 'midday',
      'completed': true,
      'date': '2026-12-20',
    },
    {
      'practiceId': 'afternoon',
      'completed': true,
      'date': '2026-12-20',
    },
  ];

  for (final completion in completions) {
  final completionId =
      '${completion['date']}_${completion['practiceId']}';

  await db
      .collection('users')
      .doc(userId)
      .collection('completions')
      .doc(completionId)
      .set({
    ...completion,
    'completedAt': Timestamp.fromDate(
      DateTime(2026, 12, 20, 12, 0),
    ),
  });
}

  // 4. Create daily progress.
  await db
      .collection('users')
      .doc(userId)
      .collection('progress')
      .doc('2026-12-20')
      .set({
    'date': '2026-12-20',
    'completedCount': 3,
    'totalPractices': 4,
    'completedPractices': {
      'morning': true,
      'midday': true,
      'afternoon': true,
      'evening': false,
    },
  });

  // 5. Create reminder settings.
  await db
      .collection('users')
      .doc(userId)
      .collection('settings')
      .doc('reminders')
      .set({
    'enabled': true,
    'timezone': 'Pacific/Auckland',

    'morning': {
      'enabled': true,
      'time': '07:00',
    },
    'midday': {
      'enabled': true,
      'time': '12:00',
    },
    'afternoon': {
      'enabled': true,
      'time': '15:00',
    },
    'evening': {
      'enabled': true,
      'time': '19:00',
    },
  });

  print('Firestore dummy data created successfully!');

  await auth.signOut();
}
