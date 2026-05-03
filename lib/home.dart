import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double totalBudget = 1000;
  double spent = 650;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        backgroundColor: Colors.deepOrange,
      ),

      body: ListView( // 👈 هنا عملنا scroll
        padding: EdgeInsets.all(16),
        children: [

          // 🔹 Welcome
          Text(
            "Welcome 👋",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20),

          // 🔹 Next Trip Card
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
            child: ListTile(
              leading: Icon(Icons.flight, color: Colors.orange),
              title: Text("Cairo → Aswan"),
              subtitle: Text("20 May - 25 May"),
            ),
          ),

          SizedBox(height: 20),

          // 🔹 Budget Progress
          Text(
            "Budget Overview",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          LinearProgressIndicator(
            value: spent / totalBudget,
            minHeight: 10,
          ),

          SizedBox(height: 10),

          Text("Spent: \$${spent.toInt()} / \$${totalBudget.toInt()}"),

          SizedBox(height: 30),

          // 🔹 Quick Actions
          Text(
            "Quick Actions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/trips');
                },
                icon: Icon(Icons.add),
                label: Text("Add Trip"),
              ),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/budget');
                },
                icon: Icon(Icons.money),
                label: Text("Add Expense"),
              ),
            ],
          ),

          SizedBox(height: 30),
        ],
      ),
    );
  }
}