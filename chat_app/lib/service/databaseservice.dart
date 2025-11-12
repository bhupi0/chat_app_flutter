import 'package:cloud_firestore/cloud_firestore.dart';

class Databaseservice {
  final String? uid;
  Databaseservice({this.uid});

//refrence for collection 
final CollectionReference usercollection = 
FirebaseFirestore.instance.collection("users");
final CollectionReference groupcollection = 
FirebaseFirestore.instance.collection("groups");

  //updating use data
  Future updateuserdata(String fullname, String email) async{
    return await usercollection.doc (uid).set({
      "fullname": fullname,
      "email":email,
      "groups":[],
      "profilepic":[],
});
  }

}