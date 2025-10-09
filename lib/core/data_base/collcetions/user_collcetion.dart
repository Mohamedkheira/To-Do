import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo/core/data_base/model/add_user.dart';

class UserCollection{
  var db = FirebaseFirestore.instance;
  CollectionReference<AddUser> getUserCollection(){
    return db.collection('users').withConverter(
      fromFirestore: (snapshot, options) => AddUser.fromFireStore(snapshot.data()),
      toFirestore: (snapshot, options) => snapshot.toFireStore(),);
  }


  Future<void> createUser(AddUser user){
   return getUserCollection().doc(user.authId).set(user);
  }

  Future<AddUser?> readData(String? uid) async {
    var doc = getUserCollection().doc(uid);
    var docSnapshot = await doc.get();
    return docSnapshot.data();
  }


}