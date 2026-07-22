import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class NoteByCategoryCard extends StatefulWidget {
  final String noteTitle;
  final String noteContent;
  final Future Function() deleteNote;
  final Future Function() editNote;
  final Function() goToSingleNote;
  const NoteByCategoryCard({
    super.key,
    required this.noteTitle,
    required this.noteContent,
    required this.deleteNote,
    required this.editNote,
    required this.goToSingleNote,
  });

  @override
  State<NoteByCategoryCard> createState() => _NoteByCategoryCardState();
}

class _NoteByCategoryCardState extends State<NoteByCategoryCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.kCardColor,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.kDefaultPadding),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: widget.editNote,
                  icon: const Icon(Icons.edit_outlined),
                  color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: widget.deleteNote,
                  icon: const Icon(Icons.delete_outlined),
                  color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.kDefaultPadding),
            GestureDetector(
              onTap: widget.goToSingleNote,
              child: Column(
                children: [
                  Text(
                    widget.noteTitle,
                    style: AppTextStyles.appTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppConstants.kDefaultPadding / 2),
                  Text(
                    widget.noteContent,
                    style: AppTextStyles.appDescriptionSmall.copyWith(
                      color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                    ),
                    textAlign: TextAlign.left,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
