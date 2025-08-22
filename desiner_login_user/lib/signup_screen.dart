import 'package:flutter/material.dart';
import 'neumorphic_styles.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'إنشاء حساب جديد',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Cairo',
                ),
              ),
              const SizedBox(height: 48.0),

              // حقول الإدخال بتصميم Neumorphism
              _buildNeumorphicTextField('الاسم الكامل', Icons.person),
              const SizedBox(height: 16.0),
              _buildNeumorphicTextField('البريد الإلكتروني', Icons.email),
              const SizedBox(height: 16.0),
              _buildNeumorphicTextField('كلمة السر', Icons.lock,
                  obscureText: true),
              const SizedBox(height: 16.0),
              _buildNeumorphicTextField('تأكيد كلمة السر', Icons.lock,
                  obscureText: true),
              const SizedBox(height: 24.0),

              // الموافقة على الشروط
              Row(
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    onChanged: (bool? newValue) {
                      setState(() {
                        _agreedToTerms = newValue!;
                      });
                    },
                    activeColor: kPrimaryColor,
                    checkColor: kBackgroundColor,
                  ),
                  const Text(
                    'أوافق على ',
                    style: TextStyle(color: Colors.white70),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'الشروط والأحكام',
                      style: TextStyle(
                        color: kPrimaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),

              // زر إنشاء الحساب (بتصميم Neumorphism)
              Container(
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: kRaisedNeumorphicShadow,
                ),
                child: TextButton(
                  onPressed: _agreedToTerms ? () {} : null,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                  ),
                  child: const Text(
                    'إنشاء الحساب',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: kBackgroundColor,
                      fontFamily: 'Changa',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32.0),

              // رابط للعودة إلى صفحة تسجيل الدخول
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text.rich(
                  TextSpan(
                    text: 'لديك حساب بالفعل؟ ',
                    style: TextStyle(color: Colors.white70),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'تسجيل الدخول',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNeumorphicTextField(String hint, IconData icon,
      {bool obscureText = false}) {
    return Container(
      decoration: BoxDecoration(
        color: kBackgroundColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: kInsetNeumorphicShadow,
      ),
      child: TextField(
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[600]),
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16.0),
        ),
      ),
    );
  }
}
