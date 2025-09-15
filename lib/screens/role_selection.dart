import 'package:flutter/material.dart';
import 'signup.dart';
import 'admin_signup.dart';

class RoleSelectionScreen extends StatelessWidget {
  void navigateToSignup(BuildContext context, String role) {
    if (role == "Tourist") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SignUpScreen(selectedRole: role),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AdminSignUpScreen(selectedRole: role),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Welcome",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // Elegant Gradient Background (Blue/Grey tones for professionalism)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2C3E50),
                    Color(0xFF34495E),
                    Color(0xFF5D6D7E),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          // Subtle, abstract shapes
          Positioned(
            top: -100,
            left: -100,
            child: _buildAbstractShape(200, Colors.white.withOpacity(0.05), BoxShape.circle),
          ),
          Positioned(
            bottom: 50,
            right: -80,
            child: _buildAbstractShape(250, Colors.white.withOpacity(0.03), BoxShape.circle),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: -50,
            child: _buildAbstractShape(150, Colors.white.withOpacity(0.04), BoxShape.circle),
          ),
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.1,
            left: 30,
            child: _buildAbstractShape(100, Colors.white.withOpacity(0.06), BoxShape.circle),
          ),

          // Main content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Identify Your Role",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.8,
                      shadows: [
                        Shadow(
                          blurRadius: 8.0,
                          color: Colors.black26,
                          offset: Offset(1.5, 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  _buildRoleCard(
                    context,
                    "Tourist",
                    Icons.account_circle,
                    const Color(0xFF2C3E50),
                  ),
                  const SizedBox(height: 20),
                  _buildRoleCard(
                    context,
                    "Central Administration",
                    Icons.dashboard,
                    const Color(0xFF34495E),
                  ),
                  const SizedBox(height: 20),
                  _buildRoleCard(
                    context,
                    "Local Administration",
                    Icons.location_on,
                    const Color(0xFF5D6D7E),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleCard(
      BuildContext context, String role, IconData icon, Color accentColor) {
    return InkWell(
      onTap: () => navigateToSignup(context, role),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 30,
              color: accentColor,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                role,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C3E50),
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAbstractShape(double size, Color color, BoxShape shape) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: shape,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.03),
            blurRadius: size / 8,
            spreadRadius: size / 16,
          ),
        ],
      ),
    );
  }
}