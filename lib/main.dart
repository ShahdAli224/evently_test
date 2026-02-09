
import 'package:evently_test/ui/screens/add_event/add_event_screen.dart';
import 'package:evently_test/ui/screens/login/login_screen.dart';
import 'package:evently_test/ui/screens/navigation/navigation_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(apiKey: "AIzaSyDWOkVm4oXZGsDPdSqkcEtxM9ZARFQXfR8",
        appId: "1:385545477652:android:961f1497a3c05b4a949101",
        messagingSenderId: "",
        projectId: "evently-test-84eb9"),
  );
  await GoogleSignIn.instance.initialize(
    serverClientId:
    '385545477652-vl1lqeaeq3n8qta952k7bqsjgvv30ist.apps.googleusercontent.com',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home:
      //AddEventScreen(),
      LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

