import 'package:flutter/material.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ('Daily Expense Tracker'),
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ExpenseHomePage(),
    );
  }
}

class ExpenseHomePage extends StatefulWidget {
  const ExpenseHomePage({super.key});

  @override
  State<ExpenseHomePage> createState() => _ExpenseHomePageState();
}

class _ExpenseHomePageState extends State<ExpenseHomePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  final List<Map<String, dynamic>> expenses = [];

  double totalExpense = 0.0;

  void addExpense() {
    final String title = titleController.text.trim();
    final String amountText = amountController.text.trim();

    if (title.isEmpty || amountText.isEmpty) {
      showSnackBar("Fields cannot be empty");
      return;
    }

    final double? amount = double.tryParse(amountText);
    if (amount == null) {
      showSnackBar("Amount must be numeric");
      return;
    }

    setState(() {
      expenses.add({'title': title, 'amount': amount});
      totalExpense += amount;
    });

    titleController.clear();
    amountController.clear();
  }

  void deleteExpense(int index) {
    setState(() {
      totalExpense -= expenses[index]['amount'];
      expenses.removeAt(index);
    });
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Expense Tracker"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input Section
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Expense Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addExpense,
                child: const Text("Add Expense"),
              ),
            ),

            const SizedBox(height: 10),
            SizedBox(
               width:double.infinity,
              child: ElevatedButton(
                onPressed: addExpense,
                child: const Text("Add Expense"),
              ),
            ),

            const SizedBox(height: 20),

            // Total Expense
            Text(
              "Total Expense: ₹${totalExpense.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Expense List
            Expanded(
              child: expenses.isEmpty
                  ? const Center(child: Text("No expenses added"))
                  : ListView.builder(
                      itemCount: expenses.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(expenses[index]['title']),
                            subtitle: Text(
                              "₹${expenses[index]['amount'].toStringAsFixed(2)}",
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteExpense(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
