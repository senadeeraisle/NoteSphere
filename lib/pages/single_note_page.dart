import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class SingleNotePage extends StatelessWidget {
  final Note note;
  const SingleNotePage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.yMMMd().format(note.date);
    return Scaffold(
      appBar: AppBar(title: const Text("Note", style: AppTextStyles.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(note.title, style: AppTextStyles.appTitle),
            const SizedBox(height: 5),
            Text(
              "Category: ${note.category}",
              style: AppTextStyles.appBody.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              formattedDate,
              style: AppTextStyles.appButton.copyWith(
                color: AppColors.kFabColor.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              note.description,
              style: AppTextStyles.appDescription.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
