import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../services/user_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // === تحكم في الحقول الأربعة ===
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // === تنظيف الموارد عند الإغلاق ===
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 33,
                        fontWeight: FontWeight.bold,
                        fontFamily: "myfont",
                      ),
                    ),
                    SizedBox(height: 15),
                    SvgPicture.asset('assets/icons/signup.svg', width: 222),
                    SizedBox(height: 35),

                    // === حقل الاسم ===
                    _buildInputField(
                      controller: nameController,
                      icon: Icons.account_circle,
                      hintText: "Your Name",
                      obscureText: false,
                    ),
                    SizedBox(height: 23),

                    // === حقل البريد الإلكتروني ===
                    _buildInputField(
                      controller: emailController,
                      icon: Icons.email,
                      hintText: "Your Email",
                      obscureText: false,
                    ),
                    SizedBox(height: 23),

                    // === حقل كلمة المرور ===
                    _buildInputField(
                      controller: passwordController,
                      icon: Icons.lock,
                      hintText: "Password",
                      obscureText: true,
                    ),
                    SizedBox(height: 23),

                    // === حقل تأكيد كلمة المرور ===
                    _buildInputField(
                      controller: confirmPasswordController,
                      icon: Icons.lock_clock,
                      hintText: "Re-enter Password",
                      obscureText: true,
                    ),
                    SizedBox(height: 25),

                    // === زر التسجيل ===
                    ElevatedButton(
                      onPressed: () async {
                        // التحقق من أن كل الحقول مملوءة
                        if (nameController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            confirmPasswordController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please fill in all fields'),
                            ),
                          );
                          return;
                        }

                        // التحقق من صيغة البريد الإلكتروني
                        if (!RegExp(
                          r'^[^@]+@[^@]+\.[^@]+',
                        ).hasMatch(emailController.text)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please enter a valid email address',
                              ),
                            ),
                          );
                          return;
                        }

                        //التحقق من طول كلمة المرور
                        if (passwordController.text.length < 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Password must be at least 6 characters long')),
                          );
                          return;
                        }

                        // التحقق من تطابق كلمتي المرور
                        if (passwordController.text !=
                            confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Passwords do not match')),
                          );
                          return;
                        }
                        // حفظ بيانات المستخدم
                        final userService = UserService();
                        await userService.saveUser(nameController.text, emailController.text);
                        Get.offNamed('/home');
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          Colors.purple,
                        ),
                        padding: MaterialStateProperty.all(
                          EdgeInsets.symmetric(horizontal: 106, vertical: 10),
                        ),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(27),
                          ),
                        ),
                      ),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 24, color: Colors.white, fontFamily: "myfont"),
                      ),
                    ),
                    SizedBox(height: 20),

                    // === رابط لدي حساب؟ ===
                    GestureDetector(
                      onTap: () => Get.toNamed('/login'),
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: TextStyle(color: Colors.black, fontSize: 16),
                          children: [
                            TextSpan(
                              text: "Log In",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),

              Positioned(
                left: 0,
                top: 0,
                child: Image.asset('assets/images/main_top.png', width: 111),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === دالة لتجنب التكرار ===
  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    required bool obscureText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.purple[100],
        borderRadius: BorderRadius.circular(66),
      ),
      width: 266,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.purple[800]),
          suffix: obscureText
              ? Icon(Icons.visibility, color: Colors.purple[900])
              : null,
          hintText: hintText,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
