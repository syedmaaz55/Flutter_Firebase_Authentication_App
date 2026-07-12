import 'package:firebaselogin/firebase/auth_service.dart';
import 'package:firebaselogin/screens/forgetpw.dart';
import 'package:firebaselogin/screens/mytext.dart';
import 'package:firebaselogin/screens/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class loginScreen extends StatelessWidget {
 loginScreen({super.key});
TextEditingController emailController = TextEditingController();
TextEditingController passswordController = TextEditingController();
GlobalKey<FormState> _formkey = GlobalKey<FormState>();
AuthService _authService = AuthService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child:Column(
          children: [
             SizedBox(height: 30,),
            Form(
              key: _formkey,
              
              child: Column(
                children: [

               

                
                  SizedBox(height: 20,),
                     //email
                      mytextfield(
                    controller: emailController,
                     hinttext: "Enter Your Email", 
                     prefixicon: Icons.email, 
                     Validator: (Value){
                      if(Value!.isEmpty){
                        return "Please Enter The Value";

                      }else if(!Value.contains("@") || !Value.contains(".com")){
                         return "Please Enter The Valid Email";

                      }

                     }
                     ),
    SizedBox(height: 20,),
                     //password 
                        mytextfield(
                    controller: passswordController,
                     hinttext: "Enter Your Password", 
                     prefixicon: Icons.password, 
                     Validator: (Value){
                      if(Value!.isEmpty){
                        return "Please Enter The Value";

                      }else if(Value.length < 6){
                         return "Password atleast 6 character";

                      }

                     }
                     ),

                     //forget password

                     TextButton(
                      onPressed: (){
                        Get.to(forgetPasword());

                      }, 
                      child: Text("Forget Password?")
                      ),
    SizedBox(height: 20,),

    Container(
      padding: EdgeInsets.only(left: 50,right: 50),
      child: ElevatedButton(
        onPressed: (){
          if(_formkey.currentState!.validate()){
            print("Form Validation");

          }
          _authService.login(emailController.text, passswordController.text);

        }, 
        
        child: Text("Login"),

        
        ),
    )

       
                ],
              )
              
              ),
          TextButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>registerScreen()));

          }, child: Text("Register Screen"))
          ],
        ),
      ),



    );
  }
}