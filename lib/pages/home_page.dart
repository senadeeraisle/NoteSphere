import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';
import 'package:notes_sphere/widgets/notes_todo_card.dart';
import 'package:notes_sphere/widgets/progress_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes Sphere", style: AppTextStyles.appTitle),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: AppConstants.kDefaultPadding),
            ProgressCard(completedTasks: 10, totalTasks: 10),
            const SizedBox(height: AppConstants.kDefaultPadding),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  //go to the notes page
                  onTap: () {
                    AppRoutes.routes.go("/notes");
                  },
                  child: NotesToDoCard(
                    icon: Icons.bookmarks_outlined,
                    title: 'Notes',
                    description: '40 notes',
                  ),
                ),
                GestureDetector(
                  //go to the todos page
                  onTap: () {
                    AppRoutes.routes.go("/todos");
                  },
                  child: NotesToDoCard(
                    icon: Icons.today_outlined,
                    title: 'To-Do List',
                    description: '10 Task',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's Progress", style: AppTextStyles.appSubTitle),
                Text("See All", style: AppTextStyles.appButton),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
