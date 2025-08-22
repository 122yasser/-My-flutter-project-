import 'package:flutter/material.dart';
import 'login_screen.dart'; // استيراد شاشة تسجيل الدخول
import 'signup_screen.dart'; // استيراد شاشة إنشاء حساب
import 'forgot_password_screen.dart'; // استيراد شاشة تغيير كلمة السر

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // لإزالة شريط "Debug"
      title: 'واجهات تطبيق',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo', // تعيين الخط الافتراضي
        useMaterial3: true,
      ),
      // تحديد الواجهات المتاحة في التطبيق
      initialRoute: '/',
      routes: {
        '/signup': (context) => const LoginScreen(),
        '/': (context) => const SignUpScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
      },
    );
  }
}
