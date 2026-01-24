import 'package:flutter/material.dart';
import 'package:sihapp/screens/place_dashboard.dart';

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
      backgroundColor: const Color(0xFF2B3A55),
      appBar: AppBar(
        title: const Text(
          "Tourist Dashboard",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Card
            const Text(
              "Profile",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(236, 255, 255, 255),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              color: Colors.white,
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person, color: Color(0xFF2B3A55)),
                      title: Text(widget.name, style: const TextStyle(color: Color(0xFF2B3A55))),
                      subtitle: const Text("Name", style: TextStyle(color: Colors.grey)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.email, color: Color(0xFF2B3A55)),
                      title: Text(widget.email, style: const TextStyle(color: Color(0xFF2B3A55))),
                      subtitle: const Text("Email", style: TextStyle(color: Colors.grey)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.phone, color: Color(0xFF2B3A55)),
                      title: Text(widget.phone, style: const TextStyle(color: Color(0xFF2B3A55))),
                      subtitle: const Text("Phone", style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Travel History
            const Text(
              "Travel History",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            ...travelHistory.map(
              (trip) => Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  color: Colors.white,
                  elevation: 3,
                  child: ListTile(
                    leading: const Icon(Icons.flight_takeoff, color: Color(0xFF2B3A55)),
                    title: Text(trip, style: const TextStyle(color: Color(0xFF2B3A55))),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Place ID Entry
            const Text(
              "Enter Place ID",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _placeIdController,
              style: const TextStyle(color: Color(0xFF2B3A55)),
              decoration: InputDecoration(
                labelText: "Place ID",
                labelStyle: const TextStyle(color: Colors.grey),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.place, color: Color(0xFF2B3A55)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: submitPlaceId,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B263B),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 40),
            // Logout Button
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF2B3A55)),
                ),
              ),
              child: const Text(
                "Logout",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B3A55),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}