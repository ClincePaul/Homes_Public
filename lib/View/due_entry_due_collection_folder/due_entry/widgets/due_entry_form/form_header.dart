import 'package:flutter/material.dart';

class FormHeader extends StatelessWidget {
  const FormHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding:EdgeInsets.only(right: 6,left: 6,bottom: 6 , top: 10),
      child: Text('Bill / Receipt and Due Details' , style: TextStyle(fontSize: 12 , fontWeight: FontWeight.bold , color: Colors.black54),)
      );
  }
}