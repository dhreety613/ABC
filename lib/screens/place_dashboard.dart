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
      appBar: AppBar(
        title: Text("${widget.placeName} Dashboard"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Place Info
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Place Info",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.place, color: Colors.blue),
                      title: Text(widget.placeName),
                      subtitle: const Text("Place Name"),
                    ),
                    ListTile(
                      leading: const Icon(Icons.vpn_key, color: Colors.blue),
                      title: Text(widget.placeId),
                      subtitle: const Text("Place ID"),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Travel Score
            Card(
              child: ListTile(
                leading: const Icon(Icons.star, color: Colors.orange),
                title: Text("Travel Score: ${widget.travelScore}/100"),
              ),
            ),
            const SizedBox(height: 20),

            // Itinerary
            const Text("Itinerary",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...widget.itinerary.map((item) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.check_circle,
                        color: Colors.green),
                    title: Text(item),
                  ),
                )),
            const SizedBox(height: 20),

            // Map placeholder
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(child: Text("Map Placeholder")),
            ),
            const SizedBox(height: 20),

            // Location sharing switch
            SwitchListTile(
              title: const Text("Share Location with Family & Friends"),
              value: locationSharing,
              onChanged: (val) {
                setState(() {
                  locationSharing = val;
                });
              },
              secondary: const Icon(Icons.share_location),
            ),
            const SizedBox(height: 20),

            // Warning messages
            if (warningMessage != null)
              Card(
                color: Colors.red[100],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    warningMessage!,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.red[900]),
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
                  icon: const Icon(Icons.warning),
                  label: const Text("SOS"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
                ElevatedButton.icon(
                  onPressed: eFirAction,
                  icon: const Icon(Icons.article),
                  label: const Text("E-FIR"),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                ),
                ElevatedButton.icon(
                  onPressed: callTextAssistance,
                  icon: const Icon(Icons.phone),
                  label: const Text("Call/Text"),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
