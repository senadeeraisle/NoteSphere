import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class NotesToDoCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  const NotesToDoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<NotesToDoCard> createState() => _NotesToDoCardState();
}

class _NotesToDoCardState extends State<NotesToDoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.kCardColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            Icon(widget.icon, size: 40),
            const SizedBox(height: 10),
            Text(widget.title, style: AppTextStyles.appDescription),
            const SizedBox(height: 5),
            Text(
              widget.description,
              style: AppTextStyles.appDescriptionSmall.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
