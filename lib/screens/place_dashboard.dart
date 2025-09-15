import 'package:flutter/material.dart';

class PlaceDashboard extends StatefulWidget {
  final String placeId;
  final String placeName;
  final List<String> itinerary;
  final double travelScore;

  const PlaceDashboard({
    required this.placeId,
    required this.placeName,
    required this.itinerary,
    required this.travelScore,
    super.key,
  });

  @override
  _PlaceDashboardState createState() => _PlaceDashboardState();
}

class _PlaceDashboardState extends State<PlaceDashboard> {
  bool locationSharing = false;
  String? warningMessage;

  void triggerWarning(String warning) {
    setState(() {
      warningMessage = warning;
    });
  }

  void sosAction() => triggerWarning("SOS triggered! Help is on the way.");
  void eFirAction() => triggerWarning("E-FIR submitted successfully!");
  void callTextAssistance() =>
      triggerWarning("Calling & texting emergency contacts...");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B3A55), // Dark blue background
      appBar: AppBar(
        title: Text(
          "${widget.placeName} Dashboard",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent, // Transparent for a uniform background
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Place Info Card
            const Text(
              "Place Info",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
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
                      leading: const Icon(Icons.place, color: Color(0xFF2B3A55)),
                      title: Text(widget.placeName, style: const TextStyle(color: Color(0xFF2B3A55))),
                      subtitle: const Text("Place Name", style: TextStyle(color: Colors.grey)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.vpn_key, color: Color(0xFF2B3A55)),
                      title: Text(widget.placeId, style: const TextStyle(color: Color(0xFF2B3A55))),
                      subtitle: const Text("Place ID", style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Travel Score Card
            const Text(
              "Travel Score",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              color: Colors.white,
              elevation: 5,
              child: ListTile(
                leading: const Icon(Icons.star, color: Colors.orange),
                title: Text(
                  "Travel Score: ${widget.travelScore}/100",
                  style: const TextStyle(color: Color(0xFF2B3A55)),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Itinerary
            const Text(
              "Itinerary",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            ...widget.itinerary.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.white,
                    elevation: 3,
                    child: ListTile(
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text(item, style: const TextStyle(color: Color(0xFF2B3A55))),
                    ),
                  ),
                )),
            const SizedBox(height: 20),

            // Map placeholder
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: const Color(0xFF1B263B), // Darker shade for contrast
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Text(
                  "Map Placeholder",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Location sharing switch
            SwitchListTile(
              title: const Text(
                "Share Location with Family & Friends",
                style: TextStyle(color: Colors.white),
              ),
              value: locationSharing,
              onChanged: (val) {
                setState(() {
                  locationSharing = val;
                });
              },
              secondary: const Icon(Icons.share_location, color: Colors.white),
              activeColor: Colors.green,
            ),
            const SizedBox(height: 20),

            // Warning messages
            if (warningMessage != null)
              Card(
                color: Colors.red[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    warningMessage!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red[900],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: sosAction,
                  icon: const Icon(Icons.warning, color: Colors.white),
                  label: const Text("SOS", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: eFirAction,
                  icon: const Icon(Icons.article, color: Colors.white),
                  label: const Text("E-FIR", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(205, 116, 201, 1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: callTextAssistance,
                  icon: const Icon(Icons.phone, color: Colors.white),
                  label: const Text("Call/Text", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 66, 138, 123),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}