import 'package:chat_app/service/databaseservice.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
final FirebaseAuth firebaseAuth=FirebaseAuth.instance;
//login 



//register 
Future registerUserwithemailandpassword(String fullname, String email , String password)async{
  try{
    User user= ( await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password)).user!;
    if(user!= null){
      //call database service 
      await Databaseservice(uid: user.uid).updateuserdata(fullname, email);
      return true;
    }


  }on FirebaseAuthException catch(e){
    print(e);
    return e;
  }
}


//signout



}
