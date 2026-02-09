import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_test/ui/model/event_dm.dart';

import '../ui/model/user_dm.dart';



  Future<UserDm> getUserDataFromFirestore(String uid)async{
    var userCollection=FirebaseFirestore.instance.collection("users");
    DocumentSnapshot snapshot=await userCollection.doc(uid).get();
    Map <String,dynamic> json=snapshot.data() as Map<String,dynamic>;
    //UserDm userDm=UserDm(id: uid, name: json['name'], email: emailController.text);
    // return userDm;
    return UserDm.fromJson(json);
  }
Future<UserDm> getOrCreateUser(UserDm user) async {
  final ref =
  FirebaseFirestore.instance.collection("users").doc(user.id);

  final doc = await ref.get();

  if (!doc.exists) {
    await ref.set(user.tojson());
    return user;
  }

  return UserDm.fromJson(doc.data()!);
}


  Future<void> createUserInFirestore(UserDm user)async{
    var userCollection=FirebaseFirestore.instance.collection("users");
    var empDoc=userCollection.doc(user.id); // create or search on this document
    // empDoc.set({
    //   "id":user.id,
    //   "name":user.name,
    //   "email":user.email,
    //   "favoriteList":user.favoriteEvents,
    // });
    empDoc.set(user.tojson());
  }


Future<void> createUserIfNotExists(UserDm user) async {
  final docRef = FirebaseFirestore.instance
      .collection("users")
      .doc(user.id);

  final docSnapshot = await docRef.get();

  if (!docSnapshot.exists) {
    await docRef.set(user.tojson());
  }
}
createEventsInFirestore(){}

Future <List<EventDm>>getEventsFromFirestore()async{
  CollectionReference collection=FirebaseFirestore.instance.collection("events");
 QuerySnapshot querySnapshot=await collection.get(); //get all events from collection events
  return querySnapshot.docs.map((doc){
    var json=doc.data() as Map<String,dynamic>;
    return EventDm.fromJson(json);
  }).toList();
}