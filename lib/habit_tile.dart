import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class HabitTile extends StatelessWidget {
  

  final String text;
  final bool isCompleted;
  final void Function(bool?) onChanged;
  final void Function(BuildContext)? editHabit;
  final void Function(BuildContext)? deleteHabit;

  const HabitTile({
    super.key,
    required this.onChanged,
    required this.isCompleted,
    required this.text,
    required this.editHabit,
    required this.deleteHabit,
  });


  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: const StretchMotion(), 
        children: [
          SlidableAction(
            onPressed: editHabit,
            backgroundColor: Colors.grey.shade700,
            icon: Icons.settings,
            borderRadius: BorderRadius.circular(5),
          ),

          SlidableAction(
            onPressed: deleteHabit,
            backgroundColor: Colors.red.shade700,
            icon: Icons.delete,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          if (onChanged != null) {
            onChanged(!isCompleted);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: isCompleted? Colors.greenAccent : Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.symmetric(horizontal: 30, vertical: 7),
          child: ListTile(
            title: Text(text, style: TextStyle(color: isCompleted? Colors.white : Theme.of(context).colorScheme.inversePrimary),),
            leading: Checkbox(
              value: isCompleted, 
              activeColor: Colors.green,
              onChanged: onChanged,
            ),
          ),
        ),
      ),
    );
  }
}

