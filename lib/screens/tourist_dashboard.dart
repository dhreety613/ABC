import 'package:flutter/material.dart';
import 'package:sihapp/screens/place_dashboard.dart'; // Make sure this path is correct

class TouristDashboard extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  TouristDashboard({
    required this.name,
    required this.email,
    required this.phone,
    super.key,
  });

  @override
  _TouristDashboardState createState() => _TouristDashboardState();
}

class _TouristDashboardState extends State<TouristDashboard> {
  final TextEditingController _placeIdController = TextEditingController();
  String? placeResult;

  // Dummy Travel History
  final List<String> travelHistory = [
    "Paris, France - 2023",
    "New Delhi, India - 2024",
    "Tokyo, Japan - 2024",
  ];

  void submitPlaceId() {
    final placeId = _placeIdController.text.trim();

    // Sample Places
    final Map<String, Map<String, dynamic>> places = {
      "P001": {
        "name": "Eiffel Tower, Paris",
        "itinerary": [
          "Day 1: Visit Eiffel Tower",
          "Day 2: Louvre Museum",
          "Day 3: Seine River Cruise",
        ],
        "travelScore": 92.0,
      },
      "P002": {
        "name": "Tokyo Tower, Japan",
        "itinerary": [
          "Day 1: Tokyo Tower visit",
          "Day 2: Shibuya Crossing & Shopping",
          "Day 3: Mt. Fuji tour",
        ],
        "travelScore": 88.0,
      },
    };

    if (places.containsKey(placeId)) {
      final place = places[placeId]!;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PlaceDashboard(
            placeId: placeId,
            placeName: place['name'],
            itinerary: place['itinerary'],
            travelScore: place['travelScore'],
          ),
        ),
      );

      _placeIdController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Place ID")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tourist Dashboard"),
        centerTitle: true,
        automaticallyImplyLeading: false, // disable back to login
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Profile",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.person, color: Colors.blue),
                      title: Text(widget.name),
                      subtitle: const Text("Name"),
                    ),
                    ListTile(
                      leading: const Icon(Icons.email, color: Colors.blue),
                      title: Text(widget.email),
                      subtitle: const Text("Email"),
                    ),
                    ListTile(
                      leading: const Icon(Icons.phone, color: Colors.blue),
                      title: Text(widget.phone),
                      subtitle: const Text("Phone"),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Travel History
            const Text("Travel History",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...travelHistory.map((trip) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.flight_takeoff,
                        color: Colors.green),
                    title: Text(trip),
                  ),
                )),
            const SizedBox(height: 20),

            // Place ID Entry
            const Text("Enter Place ID",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: _placeIdController,
              decoration: const InputDecoration(
                labelText: "Place ID",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.place),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: submitPlaceId,
              child: const Text("Submit"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
