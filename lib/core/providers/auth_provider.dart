import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/core/data_base/collcetions/user_collcetion.dart';
import 'package:todo/core/data_base/model/add_user.dart';

class AppAuthProvider extends ChangeNotifier {
  UserCollection userCollection = UserCollection();
  User? authUser;
  AddUser? addUser;

  AppAuthProvider() {
    authUser = FirebaseAuth.instance.currentUser;
    if (authUser != null) {
      signInWithUid(authUser!.uid);
    }
  }

  void signInWithUid(String uid) async {
    addUser = await userCollection.readData(uid);
    notifyListeners();
  }

  bool isLoggedIn() {
    return authUser != null;
  }

  void login(User newUser) {
    authUser = newUser;
  }

  void logout() {
    authUser = null;
    FirebaseAuth.instance.signOut();
  }

  Future<AddUser?> createUserWithEmailAndPassword(
    String email,
    String password,
    String fullName,
  ) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
        email: email,
        password: password
     );
    if (credential.user != null) {
      login(credential.user!);
      // insert from firebase
      addUser = AddUser(
        authId: credential.user?.uid,
        email: email,
        fullName: fullName,
      );
      var result = await userCollection.createUser(addUser!);
      return addUser!;
    }

    return null;
  }

  Future<AddUser?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);

    if (credential.user != null) {
      login(credential.user!);
      // sign from database
      addUser = await userCollection.readData(credential.user!.uid);
    }
      return addUser;
  }
}
