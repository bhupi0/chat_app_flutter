import 'package:chat_app/helper/helper_function.dart';
import 'package:chat_app/pages/auth/homepage.dart';
import 'package:chat_app/pages/loginpage.dart';
import 'package:chat_app/shared/constrant.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb){
 await Firebase.initializeApp(options: FirebaseOptions(
    apiKey: Constrant.apiKey,
     appId: Constrant.appId,
      messagingSenderId: Constrant.messagingSenderId,
       projectId: Constrant.projectId,
       )
       );
  }
  else{
    await Firebase.initializeApp();
    
  };
 runApp (const myapp());
}
class myapp extends StatefulWidget {
  const myapp({super.key});
  

  @override
  State<myapp> createState() => _myappState();
}


class _myappState extends State<myapp> {
  bool isSinedin = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserloggedinstatus();
    
  }
  getUserloggedinstatus()  async{
    await 
      HelperFunctions.getUserloggedinstatus().then((value){
        if(value!=null){
          isSinedin=value;

        }
      });
    
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Constrant().primarycolor,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: isSinedin? Homepage() : const Loginpage(),
    );
  }
}