import 'package:flutter/material.dart';
import 'package:my_daily_task/ui/screens/forget_password_verify_otp_screen.dart';
import 'package:my_daily_task/ui/widgets/screen_background.dart';

class ForgetPasswordEmailVerify extends StatelessWidget {
  const ForgetPasswordEmailVerify({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),
              Text(
                'Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 25),
              Text(
                'A 6 digits OTP will be sent to your email address',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 25),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgetPasswordVerifyOtpScreen(),
                    ),
                  );
                },
                child: Icon(Icons.arrow_circle_right_outlined),
              ),
              SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'Already have an account?',
                        children: [
                          TextSpan(
                            text: '  Sign In',
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
