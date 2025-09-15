import 'package:flutter/material.dart';

class LocalAdminDashboard extends StatefulWidget {
  final String role;
  final String name;
  final String email;

  const LocalAdminDashboard({
    Key? key,
    required this.role,
    required this.name,
    required this.email,
  }) : super(key: key);

  @override
  _LocalAdminDashboardState createState() => _LocalAdminDashboardState();
}

class _LocalAdminDashboardState extends State<LocalAdminDashboard> {
  // Dummy data for alerts and warnings, categorized by type
  final List<String> sosAlerts = [
    "SOS: Tourist John Doe at lat 28.70, long 77.10 (Qutub Minar)",
    "SOS: Tourist Jane Smith at lat 28.61, long 77.22 (Red Fort)"
  ];

  final List<String> eFirReports = [
    "E-FIR: Pickpocketing reported near India Gate",
    "E-FIR: Lost Passport reported at Connaught Place"
  ];

  final List<String> disasterWarnings = [
    "Heavy Rain Warning: Local area of Hauz Khas. Avoid low-lying areas."
  ];

  final List<String> dangerZoneWarnings = [
    "Danger Zone Alert: Tourist entered high-risk area near Nizamuddin Dargah"
  ];

  final List<String> deviationAlerts = [
    "Path Deviation: Tourist Mary Jones deviated from planned itinerary at Agrasen ki Baoli"
  ];

  final List<String> inactivityAlerts = [
    "Inactivity Alert: Tourist Michael Brown's location has not changed for 4 hours at Humayun's Tomb"
  ];

  final List<String> dropOffAlerts = [
    "Drop-off Alert: Tourist David Wilson's location signal was lost near Jantar Mantar"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B3A55),
      appBar: AppBar(
        title: Text(
          "${widget.role} Dashboard",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Welcome, ${widget.name}!",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "You are logged in as a ${widget.role}.",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 30),
            _buildAlertsSection(
              title: "SOS Alerts",
              alerts: sosAlerts,
              icon: Icons.warning,
              color: Colors.red,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "E-FIR Reports",
              alerts: eFirReports,
              icon: Icons.article,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "Disaster Warnings",
              alerts: disasterWarnings,
              icon: Icons.cloud,
              color: Colors.amber,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "Danger Zone Alerts",
              alerts: dangerZoneWarnings,
              icon: Icons.dangerous,
              color: Colors.red.shade900,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "Path Deviation",
              alerts: deviationAlerts,
              icon: Icons.alt_route,
              color: Colors.blue.shade300,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "Inactivity",
              alerts: inactivityAlerts,
              icon: Icons.timer_off,
              color: Colors.grey.shade600,
            ),
            const SizedBox(height: 20),
            _buildAlertsSection(
              title: "Drop-off",
              alerts: dropOffAlerts,
              icon: Icons.location_off,
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  // Reusable widget to build a section of alerts
  Widget _buildAlertsSection({
    required String title,
    required List<String> alerts,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        if (alerts.isEmpty)
          const Text(
            "No new alerts.",
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          )
        else
          ...alerts.map((alert) => Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  color: Colors.white,
                  elevation: 3,
                  child: ListTile(
                    leading: Icon(icon, color: color),
                    title: Text(alert, style: const TextStyle(color: Color(0xFF2B3A55))),
                  ),
                ),
              )),
      ],
    );
  }
}