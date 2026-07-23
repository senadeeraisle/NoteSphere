import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class HomePageTodoCard extends StatelessWidget {
  final String todoTitle;
  final String date;
  final String time;
  final bool isDone;
  const HomePageTodoCard({
    super.key,
    required this.todoTitle,
    required this.date,
    required this.time,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.kCardColor,
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(todoTitle, style: AppTextStyles.appDescription),
                Text(
                  "${DateFormat.yMMMd().format(DateTime.parse(date))} ${DateFormat.Hm().format(DateTime.parse(time))}",
                  style: AppTextStyles.appBody.copyWith(
                    fontSize: 14,
                    color: AppColors.kWhiteColor.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isDone ? Icons.done_all_outlined : Icons.done_all_outlined,
            color: isDone ? Colors.greenAccent : Colors.redAccent,
          ),
        ],
      ),
    );
  }
}
