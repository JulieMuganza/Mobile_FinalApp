import 'package:flutter/material.dart';

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.bar_chart, size: 100, color: Colors.blueGrey),
          SizedBox(height: 20),
          Text("Reports will be here soon!", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
