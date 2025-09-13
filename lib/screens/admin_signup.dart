import 'package:flutter/material.dart';
import 'signin.dart';

class AdminSignUpScreen extends StatefulWidget {
  final String selectedRole;

  AdminSignUpScreen({required this.selectedRole});

  @override
  _AdminSignUpScreenState createState() => _AdminSignUpScreenState();
}

class _AdminSignUpScreenState extends State<AdminSignUpScreen> {
  int currentStep = 0;

  final _adminIdController = TextEditingController();
  final _otpController = TextEditingController();
  bool otpSent = false;
  bool kycDone = false;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  bool detailsDone = false;

  bool agreeTerms = false;
  bool agreePrivacy = false;

  void sendOtp() {
    if (_adminIdController.text.isNotEmpty) {
      setState(() {
        otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP sent to Admin’s registered phone")),
      );
    }
  }

  void verifyOtp() {
    if (_otpController.text == "123456") {
      setState(() {
        kycDone = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Admin KYC Verified ✅")),
      );
      nextStep();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP ❌")),
      );
    }
  }

  void savePersonalDetails() {
    if (_nameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty) {
      setState(() {
        detailsDone = true;
      });
      nextStep();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all details")),
      );
    }
  }

  void completeSignUp() {
    if (agreeTerms && agreePrivacy) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${widget.selectedRole} Registered 🎉")),
      );

      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SignInScreen(role: widget.selectedRole),
          ),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You must agree to all consents")),
      );
    }
  }

  void nextStep() {
    if (currentStep < 2) {
      setState(() {
        currentStep++;
      });
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.selectedRole} Sign Up"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // back to Role Selection
          },
        ),
      ),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: currentStep,
        onStepContinue: () {
          if (currentStep == 0) {
            otpSent && _otpController.text.isNotEmpty ? verifyOtp() : sendOtp();
          } else if (currentStep == 1) {
            savePersonalDetails();
          } else if (currentStep == 2) {
            completeSignUp();
          }
        },
        onStepCancel: previousStep,
        steps: [
          Step(
            title: Text("KYC"),
            isActive: currentStep >= 0,
            state: kycDone ? StepState.complete : StepState.indexed,
            content: Column(
              children: [
                TextField(
                  controller: _adminIdController,
                  decoration: InputDecoration(
                    labelText: "Admin ID",
                    prefixIcon: Icon(Icons.admin_panel_settings),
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
              ],
            ),
          ),
          Step(
            title: Text("Details"),
            isActive: currentStep >= 1,
            state: detailsDone ? StepState.complete : StepState.indexed,
            content: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: "Full Name"),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: "Email"),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _phoneController,
                  decoration: InputDecoration(labelText: "Phone Number"),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          Step(
            title: Text("Consents"),
            isActive: currentStep >= 2,
            state: (agreeTerms && agreePrivacy)
                ? StepState.complete
                : StepState.indexed,
            content: Column(
              children: [
                CheckboxListTile(
                  value: agreeTerms,
                  onChanged: (val) {
                    setState(() => agreeTerms = val ?? false);
                  },
                  title: Text("I agree to the Terms & Conditions"),
                ),
                CheckboxListTile(
                  value: agreePrivacy,
                  onChanged: (val) {
                    setState(() => agreePrivacy = val ?? false);
                  },
                  title: Text("I agree to the Privacy Policy"),
                ),
              ],
            ),
          ),
        ],
        controlsBuilder: (context, details) {
          final isLastStep = currentStep == 2;
          return Row(
            children: [
              if (currentStep != 0)
                ElevatedButton(
                  onPressed: details.onStepCancel,
                  child: Text("Back"),
                ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: details.onStepContinue,
                child: Text(isLastStep ? "Complete Sign Up" : "Next"),
              ),
            ],
          );
        },
      ),
    );
  }
}
