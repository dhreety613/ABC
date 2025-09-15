import 'package:flutter/material.dart';
import 'signin.dart';

class SignUpScreen extends StatefulWidget {
  final String selectedRole;

  SignUpScreen({required this.selectedRole});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int currentStep = 0;

  final _idController = TextEditingController();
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
    if (_idController.text.isNotEmpty && _idController.text.length > 6) {
      setState(() {
        otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP sent to your registered mobile number")),
      );
    }
  }

  void verifyOtp() {
    if (_otpController.text == "123456") {
      setState(() {
        kycDone = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("KYC Verified ")),
      );
      nextStep();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP ")),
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
        SnackBar(content: Text("Registered as ${widget.selectedRole} 🎉")),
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
      backgroundColor: const Color(0xFF2B3A55),
      appBar: AppBar(
        title: Text(
          "Sign Up - ${widget.selectedRole}",
          style: const TextStyle(color: Colors.white),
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
      body: Theme(
        data: ThemeData(
          canvasColor: const Color(0xFF2B3A55),
          colorScheme: ColorScheme.fromSwatch().copyWith(
            primary: const Color(0xFF1B263B),
            onSurface: Colors.white54,
          ),
        ),
        child: Stepper(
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
              title: const Text(
                "KYC",
                style: TextStyle(color: Colors.white),
              ),
              isActive: currentStep >= 0,
              state: kycDone ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  TextField(
                    controller: _idController,
                    style: const TextStyle(color: Color(0xFF2B3A55)),
                    decoration: InputDecoration(
                      labelText: "Aadhaar / Passport Number",
                      labelStyle: const TextStyle(color: Colors.grey),
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.perm_identity, color: Color(0xFF2B3A55)),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  if (otpSent) ...[
                    const SizedBox(height: 20),
                    TextField(
                      controller: _otpController,
                      style: const TextStyle(color: Color(0xFF2B3A55)),
                      decoration: InputDecoration(
                        labelText: "Enter OTP",
                        labelStyle: const TextStyle(color: Colors.grey),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: const Icon(Icons.lock, color: Color(0xFF2B3A55)),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ],
              ),
            ),
            Step(
              title: const Text("Details", style: TextStyle(color: Colors.white)),
              isActive: currentStep >= 1,
              state: detailsDone ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(color: Color(0xFF2B3A55)),
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      labelStyle: const TextStyle(color: Colors.grey),
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _emailController,
                    style: const TextStyle(color: Color(0xFF2B3A55)),
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: const TextStyle(color: Colors.grey),
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _phoneController,
                    style: const TextStyle(color: Color(0xFF2B3A55)),
                    decoration: InputDecoration(
                      labelText: "Phone Number",
                      labelStyle: const TextStyle(color: Colors.grey),
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
            ),
            Step(
              title: const Text("Consents", style: TextStyle(color: Colors.white)),
              isActive: currentStep >= 2,
              state: (agreeTerms && agreePrivacy) ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  CheckboxListTile(
                    value: agreeTerms,
                    onChanged: (val) {
                      setState(() => agreeTerms = val ?? false);
                    },
                    title: const Text("I agree to the Terms & Conditions", style: TextStyle(color: Colors.white)),
                    activeColor: const Color(0xFF1B263B),
                    checkColor: Colors.white,
                  ),
                  CheckboxListTile(
                    value: agreePrivacy,
                    onChanged: (val) {
                      setState(() => agreePrivacy = val ?? false);
                    },
                    title: const Text("I agree to the Privacy Policy", style: TextStyle(color: Colors.white)),
                    activeColor: const Color(0xFF1B263B),
                    checkColor: Colors.white,
                  ),
                ],
              ),
            ),
          ],
          controlsBuilder: (context, details) {
            final isLastStep = currentStep == 2;
            return Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Row(
                children: [
                  if (currentStep != 0)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepCancel,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Back", style: TextStyle(color: Color(0xFF2B3A55))),
                      ),
                    ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: details.onStepContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B263B),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        isLastStep ? "Complete Sign Up" : "Next",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
