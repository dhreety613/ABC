import 'package:flutter/material.dart';
import 'tourist_dashboard.dart';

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
        SnackBar(content: Text("OTP sent to registered number")),
      );
    }
  }

  void verifyOtp() {
    if (_otpController.text == "123456") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successful ✅")),
      );

      // Redirect based on role
      Future.delayed(Duration(seconds: 1), () {
        if (widget.role == "Tourist") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => TouristDashboard(
                name: "John Doe",
                email: "john@example.com",
                phone: "9876543210",
              ),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => AdminDashboard(role: widget.role),
            ),
          );
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP ❌")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String inputLabel;
    Icon inputIcon;

    if (widget.role == "Tourist") {
      inputLabel = "Aadhaar or Passport Number";
      inputIcon = Icon(Icons.badge);
    } else {
      inputLabel = "${widget.role} ID";
      inputIcon = Icon(Icons.admin_panel_settings);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.role} Sign In"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // back to SignUp
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _idController,
              decoration: InputDecoration(
                labelText: inputLabel,
                prefixIcon: inputIcon,
              ),
            ),
            if (otpSent) ...[
              SizedBox(height: 20),
              TextField(
                controller: _otpController,
                decoration: InputDecoration(
                  labelText: "Enter OTP",
                  prefixIcon: Icon(Icons.lock),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: otpSent ? verifyOtp : sendOtp,
              child: Text(otpSent ? "Verify OTP" : "Send OTP"),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  final String role;

  AdminDashboard({required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$role Dashboard"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Text(
          "Welcome to $role Dashboard 🎉",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
