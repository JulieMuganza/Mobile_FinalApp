import 'package:flutter/material.dart';

class AddSavingGoalScreen extends StatelessWidget {
  const AddSavingGoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController targetController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Add Saving Goal")),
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
                // Save logic here
                Navigator.pop(context);
              },
              child: const Text("Save Goal"),
            ),
          ],
        ),
      ),
    );
  }
}
