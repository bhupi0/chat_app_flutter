import 'package:flutter/material.dart';
const textinputdecoration = InputDecoration(
labelStyle: TextStyle(
  color: Colors.black,
),
focusedBorder: OutlineInputBorder(
  borderSide: BorderSide(color: Colors.blueAccent, width: 2,),
),
enabledBorder: OutlineInputBorder(
  borderSide: BorderSide(color: Colors.deepOrange, width: 2),
),
errorBorder: OutlineInputBorder(
  borderSide: BorderSide(color: Colors.deepOrange, width: 2),
),
);
void nextscreen (context, Page){
  Navigator.push(context, MaterialPageRoute(builder: (context)=> Page));
}
void nextscreenreplace (context, Page){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Page));
}


void showsnackbar(context,Color, message,){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message, style: const TextStyle(fontSize: 15), ), backgroundColor: Color,duration: const Duration(seconds: 1), action: SnackBarAction(label: "ok", onPressed: (){},textColor: Colors.white,),),
  );

}