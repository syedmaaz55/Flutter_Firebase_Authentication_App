import 'package:firebaselogin/firebase/auth_service.dart';
import 'package:firebaselogin/screens/mytext.dart';
import 'package:flutter/material.dart';

class forgetPasword extends StatelessWidget {
 forgetPasword({super.key});
TextEditingController emailController = TextEditingController();
AuthService _authService = AuthService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(

   body: Center(
    child: Column(
      children: [
           //image 
           Image.asset("assets/images/forget.png"),

           //Email
SizedBox(height: 20,),
           mytextfield(
            controller: emailController, 
            hinttext: "Enter Your Email",
             prefixicon: Icons.email,
              Validator:(Value){
                      if(Value!.isEmpty){
                        return "Please Enter The Value";

                      }else if(!Value.contains("@") || !Value.contains(".com")){
                         return "Please Enter The Valid Email";

                      }

                     }
              
              ),

              //button
             SizedBox(height: 20,), 
    Container(
      padding: EdgeInsets.only(left: 50,right: 50),
      child: ElevatedButton(
        onPressed: (){
          _authService.forget(emailController.text);
        

        }, 
        
        child: Text("Send Email"),

        
        ),
    )
      ],
    ),
   ),
    


    );
  }
}