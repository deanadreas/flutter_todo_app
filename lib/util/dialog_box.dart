import 'package:flutter/material.dart';
import 'package:flutter_todo_app/util/my_button.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;
  const DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[200],
      content: Padding(
      padding: EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
         TextField(
          decoration: InputDecoration(
            hintText: 'Task Name',
            border: OutlineInputBorder()
          ),
          controller: controller,
         ),
         const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
             MyButton(onPressed: onSave, butName: 'save',),
             MyButton(onPressed: onCancel, butName: 'cancel',) 
            ]
          )
        ],
      )
      )
    );
  }
}
