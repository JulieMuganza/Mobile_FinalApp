import 'package:flutter/material.dart';

class EditSavingGoalScreen extends StatelessWidget {
  final String currentName;
  final double currentTarget;

  const EditSavingGoalScreen({
    super.key,
    required this.currentName,
    required this.currentTarget,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController(
      text: currentName,
    );
    final TextEditingController targetController = TextEditingController(
      text: currentTarget.toString(),
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Saving Goal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Goal Name"),
            TextField(controller: nameController),
            const SizedBox(height: 20),
            const Text("Target Amount"),
            TextField(
              controller: targetController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Update logic here
                Navigator.pop(context);
              },
              child: const Text("Update Goal"),
            ),
          ],
        ),
      ),
    );
  }
}
