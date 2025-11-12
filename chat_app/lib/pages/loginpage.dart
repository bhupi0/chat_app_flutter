import 'package:chat_app/pages/register_page.dart';
import 'package:chat_app/widgets/widgets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final fomKey = GlobalKey<FormState>();
  String email= "";
  String Password= "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(key: fomKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:<Widget> [
            Text("GuffGaff", style: TextStyle(color: Colors.red, fontSize:40,fontWeight: FontWeight.bold),),
            SizedBox(
              height: 5,
            ),
            Text("Let's talk and create memories", style: TextStyle(fontSize: 20,color: Colors.black),),
            Image.network("https://static.vecteezy.com/system/resources/previews/034/115/987/non_2x/young-people-using-smartphones-for-online-communication-and-social-media-interaction-flat-cartoon-character-illustration-set-vector.jpg"),
            //Image.asset("chat_app/assets/pht.jpg")
            TextFormField(
              decoration: textinputdecoration.copyWith(
                labelText: "Email",
                prefixIcon: Icon(Icons.email,
                color: Theme.of(context).primaryColor),),
                onChanged: (val){
                  setState(() {
                    email= val;
                    print(email);
                    
                  });
                },
                //for validation of email 
                validator: (val){
                  return RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+\.[a-zA-Z]+$").hasMatch(val!)? null: "please enter valid email";
                },
            ),
            SizedBox(
              height: 15,
            ),
            TextFormField(
              obscureText: true,
              decoration: textinputdecoration.copyWith(
                labelText: "Password",
                prefixIcon: Icon(Icons.lock,
                color: Theme.of(context).primaryColor),),
                  validator: (val){
                    if (val!.length< 6){
                      return "password must be more than 6 character";
                    }
                    else{
                      return null;
                    }
                  },

                  onChanged: (val){
                  setState(() {
                    Password= val;
                    print(Password);
                    
                  });
                  },
                    

              
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: double.infinity,
          
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange
                   
                  ),
                  child: const Text("Sign In ",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
                  onPressed: (){
                    login();
                  },
                  )
              ),
            
            const SizedBox(
              height: 10, 
            ),
            Text.rich (TextSpan(
              text: "Don't have an account?",style: TextStyle(fontSize: 17),
                children: <TextSpan>[
                  TextSpan(
                    text: " Register here",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
                    recognizer: TapGestureRecognizer()..onTap= (){
                      nextscreenreplace(context, RegisterPage());
                    }
                  )

                  ],
            )
               
              ),

            

              
            
          ],

          
        ),
        
        ),
      ),
      
    );
  }
   login(){}
  }