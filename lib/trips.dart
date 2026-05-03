import 'package:flutter/material.dart';

class Trips extends StatefulWidget {
  const Trips({super.key});

  @override
  State<Trips> createState() => _TripsState();
}

class _TripsState extends State<Trips> {

  List<Map<String, String>> trips = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  // 🔹 Dialog لإضافة رحلة
  void addTripDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Trip"),

          content: SingleChildScrollView(
            child: Column(
              children: [

                TextField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: "Trip Name"),
                ),

                TextField(
                  controller: placeController,
                  decoration: InputDecoration(labelText: "Destination"),
                ),

                TextField(
                  controller: dateController,
                  decoration: InputDecoration(labelText: "Date"),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  trips.add({
                    "title": titleController.text,
                    "place": placeController.text,
                    "date": dateController.text,
                  });
                });

                titleController.clear();
                placeController.clear();
                dateController.clear();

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
        title: Text("Trips"),
        backgroundColor: Colors.deepOrange,
      ),

      // 🔹 عرض الرحلات
      body: trips.isEmpty
          ? Center(child: Text("No trips yet 😢"))
          : ListView.builder(
        itemCount: trips.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.flight, color: Colors.orange),

              title: Text(trips[index]["title"]!),

              subtitle: Text(
                "${trips[index]["place"]} - ${trips[index]["date"]}",
              ),
            ),
          );
        },
      ),

      // 🔹 زرار الإضافة
      floatingActionButton: FloatingActionButton(
        onPressed: addTripDialog,
        backgroundColor: Colors.deepOrange,
        child: Icon(Icons.add),
      ),
    );
  }
}