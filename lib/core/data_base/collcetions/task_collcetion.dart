import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo/core/data_base/model/add_task.dart';

class TaskCollection {
  var db = FirebaseFirestore.instance;

  CollectionReference<Task> getTaskCollection(userId) {
    return db
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .withConverter(
          fromFirestore: (snapshot, options) =>
              Task.fromFirestore(snapshot.data()),
          toFirestore: (snapshot, options) => snapshot.toFirestore(),
        );
  }

  Future<void> createTask(String userId, Task task) {
    var docRef = getTaskCollection(userId).doc(); //id generated
    task.id = docRef.id;
    return docRef.set(task);
  }

  Future<List<Task>> getAllTasks(String userId, int selectedDate) async {
    var querySnapshot = await getTaskCollection(userId)
        .where('date', isEqualTo: selectedDate)
        .orderBy('time', descending: false)
        .get();

    var taskList = querySnapshot.docs
        .map((dataSnapshot) => dataSnapshot.data())
        .toList();
    return taskList;
  }




  // to use real time by firebase
  Stream<QuerySnapshot<Task>> listenForTasks(String userId, int selectedDate) async* {
    yield* getTaskCollection(userId)
        .where('date', isEqualTo: selectedDate)
        .orderBy('time', descending: false)
        .snapshots();
  }

  Future<void> removeTask(userId, Task task) {
    var docRef = getTaskCollection(userId).doc(task.id ?? '');
    return docRef.delete();
  }

  Future<void> updateTask(userId, Task task) {
    var docRef = getTaskCollection(userId).doc(task.id ?? '');
    return docRef.update(task.toFirestore());
  }
}
