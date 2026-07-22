import 'package:flutter/material.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class TodoCard extends StatefulWidget {
  final ToDos toDo;
  final bool isCompleted;
  final Function() isCheckBoxChecked;
  const TodoCard({
    super.key,
    required this.toDo,
    required this.isCompleted,
    required this.isCheckBoxChecked,
  });

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.kCardColor,
      ),
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        title: Text(widget.toDo.title, style: AppTextStyles.appDescription),
        subtitle: Row(
          children: [
            Text(
              "${widget.toDo.date.day}/${widget.toDo.date.month}/${widget.toDo.date.year}",
              style: AppTextStyles.appDescriptionSmall.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "${widget.toDo.time.hour}:${widget.toDo.date.minute}",
              style: AppTextStyles.appDescriptionSmall.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
        trailing: Checkbox(
          value: widget.isCompleted,
          onChanged: (value) => widget.isCheckBoxChecked(),
        ),
      ),
    );
  }
}
