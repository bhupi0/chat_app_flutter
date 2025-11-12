import 'package:chat_app/helper/helper_function.dart';
import 'package:chat_app/pages/auth/homepage.dart';
import 'package:chat_app/pages/loginpage.dart';
import 'package:chat_app/service/auth_service.dart';
import 'package:chat_app/widgets/widgets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool _isLoading = false;
  final formKey= GlobalKey<FormState>();
  String email='';
  String password= '';
  String fullname ='' ;
  AuthService authService= AuthService();
  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: _isLoading?Center(child: CircularProgressIndicator(color: Theme.of(context).primaryColor,),) : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(key: formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:<Widget> [
            Text("GuffGaff", style: TextStyle(color: Colors.red, fontSize:40,fontWeight: FontWeight.bold),),
            SizedBox(
              height: 5,
            ),
            Text("Let's connect & talk", style: TextStyle(fontSize: 20,color: Colors.black),),
            Image.network("https://media.istockphoto.com/id/1262582481/vector/chat-messages-smartphone-sms-on-mobile-phone-screen-man-woman-couple-chatting-messaging.jpg?s=612x612&w=0&k=20&c=KrRgOU5QHAoTe9NJvfu0vhRFsHxbwQRPRNAmPh4ml6Q="),
            //Image.asset("chat_app/assets/img.webp"),
             TextFormField(
              decoration: textinputdecoration.copyWith(
                labelText: "Fullname",
                prefixIcon: Icon(Icons.person,
                color: Theme.of(context).primaryColor),),
                onChanged: (val){
                  setState(() {
                    fullname= val;
                   
                  
                  });
                  
                },
                validator: (val){
                  if(val!.isNotEmpty){
                    return null;
                  }
                  else{
                    return"please enter Fullname";
                    }
                  
                },
                ),
              
                SizedBox(
                  height: 8,
                ),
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
                    password= val;
                    print(password);
                    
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
                  child: const Text("Register",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
                  onPressed: (){
                    register();
                  },
                  )
              ),
            
            const SizedBox(
              height: 10, 
            ),
            Text.rich (TextSpan(
              text: "Already have an account?",style: TextStyle(fontSize: 17),
                children: <TextSpan>[
                  TextSpan(
                    text: " Sign In ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
                    recognizer: TapGestureRecognizer()..onTap= (){
                      nextscreenreplace(context, Loginpage());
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
  register()async{
    if( formKey.currentState!.validate()){
      setState(() {
        _isLoading= true;


      });
      await authService.registerUserwithemailandpassword(fullname, email, password)
      .then((onValue)async{
        if (onValue==  true) {
        await HelperFunctions.saveuserloggedinstatus(true);
        await HelperFunctions.saveuseremailsf(email);
        await HelperFunctions.saveusernamesf(fullname);
        nextscreenreplace(context, const Homepage());
          //saving state



        }
        else{
          showsnackbar(context,  Colors.red, onValue);
          setState(() {
            _isLoading= false;
            
          });
        }
      });
    }

  }
}