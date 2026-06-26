import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String butName;
  const MyButton({
    super.key,
    required this.onPressed,
    required this.butName,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Colors.grey[600],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8)
      ),
      child: Text(
        butName,
        style: TextStyle( 
          color: Colors.grey[350],
          fontSize: 16,
        ),
      )
    );
  }
}
