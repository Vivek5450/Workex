import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:workex_jobs_flutter/controller/auth_controller.dart';
import 'package:workex_jobs_flutter/services/preference_service.dart';

Future<String?> getFirebaseToken() async {
  try {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission for iOS (optional for Android)
    await messaging.requestPermission();

    // Get Firebase Cloud Messaging (FCM) token
    String? token = await messaging.getToken();
    return token;

  } catch (e) {
    print("Error retrieving token: $e");
  }
}

Future<void> getFirebaseUserId() async {
  try {
    FirebaseAuth auth = FirebaseAuth.instance;
    UserCredential userCredential = await auth.signInAnonymously();
    String userId = userCredential.user!.uid;

    print("Firebase User ID: $userId");
    // Use this user ID in your API
  } catch (e) {
    print("Error retrieving user ID: $e");
  }
}


void startFirebaseLogin(AuthController viewModel) {
  viewModel.setFirebaseAuthError(null);
  FirebaseAuth mAuth = FirebaseAuth.instance;

  mAuth.signInAnonymously().then((authResult) {
    if (authResult.user != null) {
      getFirebaseIdToken(viewModel, authResult.user!);
      viewModel.setFirebaseId(authResult.user!.uid);
    }
  }).catchError((error) {
    viewModel.setFirebaseAuthError(error.toString());
    if (viewModel.firebaseAnonymousLoginFailedAttempts++ <= 3) {
      startFirebaseLogin(viewModel);
      return;
    }
    viewModel.setFirebaseId(null);
  });
}

void getFirebaseIdToken(AuthController viewModel, User user) {
  user.getIdToken().then((token) {
    // Handle token if needed
    if (kDebugMode) {
      print('Firebase ID TOKEN: $token');
    }
    PreferenceService().setFirebaseIDToken(token);
  }).catchError((error) {
    viewModel.setFirebaseAuthError(error.toString());
  });
}
