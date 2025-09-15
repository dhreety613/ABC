import 'package:flutter/material.dart';

class AdminDashboard extends StatefulWidget {
  final String role;
  final String name;
  final String email;

  const AdminDashboard({
    Key? key,
    required this.role,
    required this.name,
    required this.email,
  }) : super(key: key);

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  // Dummy data for all admins. In a real app, this would come from a backend.
  final List<Map<String, String>> allAdmins = [
    {"role": "Central Administration", "name": "Central Admin A", "email": "central.admin.a@example.com"},
    {"role": "Local Administration", "name": "Local Admin B", "email": "local.admin.b@example.com"},
    {"role": "Local Administration", "name": "Local Admin C", "email": "local.admin.c@example.com"},
    {"role": "Central Administration", "name": "Central Admin D", "email": "central.admin.d@example.com"},
  ];

  @override
  Widget build(BuildContext context) {
    // Filter the list to show only Local Administration roles
    final localAdmins = allAdmins.where((admin) => admin['role'] == 'Local Administration').toList();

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
            const Text(
              "Local Administrators",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            if (localAdmins.isEmpty)
              const Text(
                "No local administrators found.",
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              )
            else
              ...localAdmins.map((admin) => Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      color: Colors.white,
                      elevation: 3,
                      child: ListTile(
                        leading: const Icon(Icons.person, color: Color(0xFF2B3A55)),
                        title: Text(
                          admin['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2B3A55),
                          ),
                        ),
                        subtitle: Text(
                          "${admin['role']!} | ${admin['email']!}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Viewing profile for ${admin['name']!}")),
                          );
                        },
                      ),
                    ),
                  )),
            const SizedBox(height: 20),
            _buildInfoCard(
              title: "Your Profile",
              icon: Icons.person,
              children: [
                _buildInfoRow(Icons.email, "Email:", widget.email),
                _buildInfoRow(Icons.account_circle, "Role:", widget.role),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  // Reusable Widgets
  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(icon, color: const Color(0xFF2B3A55)),
              title: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B3A55),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2B3A55),
            ),
          ),
        ],
      ),
    );
  }
}