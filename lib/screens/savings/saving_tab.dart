import 'package:flutter/material.dart';

class SavingTab extends StatelessWidget {
  const SavingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Savings")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Your Saving Goals 💰",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder:
                    (_, index) => Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: const Icon(Icons.savings),
                        title: Text("Goal ${index + 1}"),
                        subtitle: const Text("Progress: \$100 / \$500"),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                    ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Navigate to add goal screen
              },
              icon: const Icon(Icons.add),
              label: const Text("Add Saving Goal"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
