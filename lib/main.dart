import 'package:flutter/material.dart';

void main() {
  runApp(const ZahraaStoreApp());
}

class ZahraaStoreApp extends StatelessWidget {
  const ZahraaStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'زهراء Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const AuthScreen(),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  int _selectedIndex = 0;

  final List<String> _tabs = [
    "تسجيل الدخول",
    "إنشاء حساب",
    "تغيير كلمة المرور"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // حل مشكلة الـ overflow
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFC1E3), Color(0xFFB0BEC5)], // وردي + رصاصي
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // --- Logo ---
                  Icon(Icons.local_florist, // أيقونة زهرة جميلة
                      size: 70, color: Colors.pink.shade700),
                  const SizedBox(height: 10),
                  Text(
                    "زهراء Store",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // --- Tabs Buttons ---
                  // ...existing code...
// --- Tabs Buttons ---
Container(
  padding: const EdgeInsets.all(6),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.3),
    borderRadius: BorderRadius.circular(30),
  ),
  child: SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_tabs.length, (index) {
        bool isSelected = _selectedIndex == index;
        return GestureDetector(
          onTap: () {
            setState(() => _selectedIndex = index);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(
                horizontal: 18, vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [
                        Color(0xFFF48FB1), // وردي متوسط
                        Color(0xFFB0BEC5) // رصاصي
                      ],
                    )
                  : null,
              color: isSelected
                  ? null
                  : Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.pink.shade200,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : [],
            ),
            child: Text(
              _tabs[index],
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Colors.grey.shade800,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }),
    ),
  ),
),
// ...existing code...
                  const SizedBox(height: 25),

                  // --- Main Card ---
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Card(
                      key: ValueKey(_selectedIndex),
                      elevation: 12,
                      shadowColor: Colors.pink.shade100,
                      color: Colors.white.withOpacity(0.9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(25),
                        child: _buildPage(_selectedIndex),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return _loginPage();
      case 1:
        return _signupPage();
      case 2:
        return _resetPasswordPage();
      default:
        return _loginPage();
    }
  }

  Widget _loginPage() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text("تسجيل الدخول",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.pink)),
        const SizedBox(height: 20),
        _inputField("البريد الإلكتروني", Icons.email),
        const SizedBox(height: 15),
        _inputField("كلمة المرور", Icons.lock, isPassword: true),
        const SizedBox(height: 25),
        _gradientButton("تسجيل الدخول"),
      ],
    );
  }

  Widget _signupPage() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text("إنشاء حساب جديد",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.pink)),
        const SizedBox(height: 20),
        _inputField("الاسم الكامل", Icons.person),
        const SizedBox(height: 15),
        _inputField("البريد الإلكتروني", Icons.email),
        const SizedBox(height: 15),
        _inputField("كلمة المرور", Icons.lock, isPassword: true),
        const SizedBox(height: 25),
        _gradientButton("إنشاء حساب"),
      ],
    );
  }

  Widget _resetPasswordPage() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text("تغيير كلمة المرور",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.pink)),
        const SizedBox(height: 20),
        _inputField("البريد الإلكتروني", Icons.email),
        const SizedBox(height: 15),
        _inputField("كلمة المرور الجديدة", Icons.lock_open, isPassword: true),
        const SizedBox(height: 25),
        _gradientButton("تغيير"),
      ],
    );
  }

  Widget _inputField(String label, IconData icon, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.pink),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _gradientButton(String text) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF48FB1), Color(0xFFB0BEC5)],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {},
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}