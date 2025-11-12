import 'package:shared_preferences/shared_preferences.dart';

class HelperFunctions {
  static String userloggedInkey = 'LOGGEDINKEY';
  static String usernamekey = "USERNAME";
  static String useremailkey = 'USERREMAILKEY';

  //saving status
  static Future<bool> saveuserloggedinstatus(bool isuserloggedn ) async{
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.setBool(userloggedInkey, isuserloggedn );
  }
  static Future<bool> saveusernamesf(String username) async{
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.setString(usernamekey, username );
  }
  static Future<bool> saveuseremailsf( String useremail ) async{
    SharedPreferences sf = await SharedPreferences.getInstance();
    return sf.setString(userloggedInkey, useremailkey );
  }

//getting data 
static Future<bool?> getUserloggedinstatus()async{
  SharedPreferences sf = await SharedPreferences.getInstance();
  return sf.getBool(userloggedInkey);
}
  
}