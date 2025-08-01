import 'package:flutter/material.dart';

class BudgetTab extends StatelessWidget {
  const BudgetTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "Monthly Budget",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.blue.shade50,
          child: ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text("Set Budget: \$500.00"),
            subtitle: const Text("Used: \$320.00"),
            trailing: const Icon(Icons.edit),
          ),
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: 0.64,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation(Colors.blueAccent),
        ),
        const SizedBox(height: 10),
        const Text("You’ve used 64% of your monthly budget."),
      ],
    );
  }
}
