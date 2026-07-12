import 'package:flutter/material.dart';

class mytextfield extends StatelessWidget {

  TextEditingController controller;
  String hinttext;
  IconData prefixicon;
  String? Function(String?)? Validator;

 mytextfield({
    super.key,
    required this.controller,
    required this.hinttext,
    required this.prefixicon,
    required this.Validator,
  });



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 50,right: 50),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          label: Text(hinttext),
          prefixIcon: Icon(prefixicon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5)
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5)
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5)
          )
        ),
        validator: Validator,
      ),
    );
  }
}