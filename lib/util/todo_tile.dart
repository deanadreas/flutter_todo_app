import 'package:flutter/material.dart';

class TodoTile extends StatelessWidget {
  final String taskName;
  final bool isCompleted;
  final void Function(bool?)? onChanged;
  final void Function()? onPressed;
  const TodoTile({
    super.key, 
    required this.taskName,
    required this.onChanged,
    required this.isCompleted,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.only(top: 10, left: 12, right: 12),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[500],
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          children: [
            Checkbox(
              value: isCompleted,
              onChanged: onChanged,
              activeColor: Colors.black,
            ),
            Text(
              taskName,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 16,
                decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
              ),
              softWrap: true,
            ),
            
            Spacer(),

            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.red),
                shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))
              ),
              onPressed: onPressed,
              child: Icon(
                Icons.delete,
                color: Colors.black,
              )
            )
          ],
        )
      )
    );
  }
}
