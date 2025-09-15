import 'package:flutter/material.dart';
import 'tourist_dashboard.dart';
import 'admin_dashboard.dart';
import 'local_admin_dashboard.dart';

class SignInScreen extends StatefulWidget {
  final String role;

  SignInScreen({required this.role});

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  bool otpSent = false;

  void sendOtp() {
    if (_idController.text.isNotEmpty) {
      setState(() {
        otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("OTP sent to registered number"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void verifyOtp() {
    if (_otpController.text == "123456") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Successful"),
          backgroundColor: Colors.green,
        ),
      );

      Future.delayed(Duration(seconds: 1), () {
        // Dummy data for navigation, in a real app this would come from the backend
        String userName = "Admin Name";
        String userEmail = "admin@example.com";
        String userPhone = "9876543210";

        if (widget.role == "Tourist") {
          userName = "John Doe";
          userEmail = "john@example.com";
          userPhone = "9876543210";
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => TouristDashboard(
                name: userName,
                email: userEmail,
                phone: userPhone,
              ),
            ),
          );
        } else if (widget.role == "Local Administration") {
          userName = "Local Admin"; // Example data for local admin
          userEmail = "local.admin@example.com";
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LocalAdminDashboard(
                role: widget.role,
                name: userName,
                email: userEmail,
              ),
            ),
          );
        } else {
          // This handles the "Central Administration" role
          userName = "Central Admin";
          userEmail = "central.admin@example.com";
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => AdminDashboard(
                role: widget.role,
                name: userName,
                email: userEmail,
              ),
            ),
          );
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Invalid OTP"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String inputLabel;
    Icon inputIcon;

    if (widget.role == "Tourist") {
      inputLabel = "Aadhaar or Passport Number";
      inputIcon = Icon(Icons.badge, color: Colors.grey.shade600);
    } else {
      inputLabel = "${widget.role} ID";
      inputIcon = Icon(Icons.admin_panel_settings, color: Colors.grey.shade600);
    }

    return Scaffold(
      backgroundColor: const Color(0xFF2E3B51),
      appBar: AppBar(
        title: const Text(
          "Sign In",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Stack(
        children: [
          Positioned(
            top: -50,
            left: -50,
            child: CustomPaint(
              painter: CirclePainter(color: Colors.white.withOpacity(0.05)),
              child: const SizedBox(width: 150, height: 150),
            ),
          ),
          Positioned(
            bottom: -80,
            right: -80,
            child: CustomPaint(
              painter: CirclePainter(color: Colors.white.withOpacity(0.05)),
              child: const SizedBox(width: 200, height: 200),
            ),
          ),
          Positioned(
            top: 100,
            right: -30,
            child: CustomPaint(
              painter: CirclePainter(color: Colors.white.withOpacity(0.05)),
              child: const SizedBox(width: 100, height: 100),
            ),
          ),
          Positioned(
            bottom: 50,
            left: -40,
            child: CustomPaint(
              painter: CirclePainter(color: Colors.white.withOpacity(0.05)),
              child: const SizedBox(width: 120, height: 120),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Welcome Back!",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sign in to your ${widget.role.toLowerCase()} account",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    Card(
                      color: Colors.white.withOpacity(0.95),
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: _idController,
                              style: TextStyle(color: Colors.grey.shade800),
                              decoration: InputDecoration(
                                labelText: inputLabel,
                                labelStyle: TextStyle(color: Colors.grey.shade600),
                                prefixIcon: inputIcon,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey.shade100,
                              ),
                            ),
                            if (otpSent) ...[
                              const SizedBox(height: 20),
                              TextField(
                                controller: _otpController,
                                style: TextStyle(color: Colors.grey.shade800),
                                decoration: InputDecoration(
                                  labelText: "Enter OTP",
                                  labelStyle: TextStyle(color: Colors.grey.shade600),
                                  prefixIcon: Icon(Icons.lock, color: Colors.grey.shade600),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ],
                            const SizedBox(height: 30),
                            ElevatedButton(
                              onPressed: otpSent ? verifyOtp : sendOtp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2E3B51),
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 5,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: Text(
                                  otpSent ? "Verify OTP" : "Send OTP",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CirclePainter extends CustomPainter {
  final Color color;
  CirclePainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width / 2, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}