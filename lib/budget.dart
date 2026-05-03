import 'package:flutter/material.dart';

class Budget extends StatefulWidget {
  const Budget({super.key});

  @override
  State<Budget> createState() => _BudgetState();
}

class _BudgetState extends State<Budget> {

  double totalBudget = 1000;

  List<Map<String, dynamic>> expenses = [
    {"title": "Hotel", "amount": 300},
    {"title": "Food", "amount": 150},
  ];

  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  double get totalSpent {
    double sum = 0;
    for (var item in expenses) {
      sum += item["amount"];
    }
    return sum;
  }

  // 🔹 Add Expense Dialog
  void addExpenseDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Expense"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Title"),
              ),

              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Amount"),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  expenses.add({
                    "title": titleController.text,
                    "amount": double.parse(amountController.text),
                  });
                });

                titleController.clear();
                amountController.clear();

                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Budget"),
        backgroundColor: Colors.deepOrange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 Total Budget
            Text(
              "Total Budget: \$${totalBudget.toInt()}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Spent: \$${totalSpent.toInt()}",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 10),

            // 🔹 Progress Bar
            LinearProgressIndicator(
              value: totalSpent / totalBudget,
              minHeight: 10,
            ),

            SizedBox(height: 20),

            Text(
              "Expenses",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            // 🔹 List of expenses
            Expanded(
              child: ListView.builder(
                itemCount: expenses.length,
                itemBuilder: (context, index) {

                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.money, color: Colors.green),

                      title: Text(expenses[index]["title"]),

                      trailing: Text(
                        "\$${expenses[index]["amount"]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      // 🔥 حذف بالمطول
                      onLongPress: () {
                        setState(() {
                          expenses.removeAt(index);
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addExpenseDialog,
        backgroundColor: Colors.deepOrange,
        child: Icon(Icons.add),
      ),
    );
  }
}