import 'package:flutter/material.dart';

class Itinerary extends StatefulWidget {
  const Itinerary({super.key});

  @override
  State<Itinerary> createState() => _ItineraryState();
}

class _ItineraryState extends State<Itinerary> {

  // كل يوم فيه ليست Activities
  Map<String, List<String>> itinerary = {
    "Day 1": ["Visit Museum", "Lunch at restaurant"],
    "Day 2": ["Nile Cruise"],
  };

  TextEditingController activityController = TextEditingController();

  // 🔹 إضافة Activity
  void addActivity(String day) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Activity"),

          content: TextField(
            controller: activityController,
            decoration: InputDecoration(labelText: "Activity"),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  itinerary[day]!.add(activityController.text);
                });

                activityController.clear();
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
        title: Text("Itinerary"),
        backgroundColor: Colors.deepOrange,
      ),

      body: ListView( // 👈 Scroll
        padding: EdgeInsets.all(10),
        children: itinerary.keys.map((day) {

          return Card(
            margin: EdgeInsets.symmetric(vertical: 10),
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔹 عنوان اليوم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        day,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () => addActivity(day),
                      ),
                    ],
                  ),

                  Divider(),

                  // 🔹 الأنشطة
                  ...itinerary[day]!.map((activity) {

                    return ListTile(
                      leading: Icon(Icons.circle, size: 10),
                      title: Text(activity),
                    );

                  }).toList(),
                ],
              ),
            ),
          );

        }).toList(),
      ),
    );
  }
}