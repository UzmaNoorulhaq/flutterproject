import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import '../services/auth_services.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final AuthService auth =
      AuthService();

  final Color bgColor =
      const Color(0xff0B0D16);

  Future loginUser() async {

    try {

      await auth.login(

        emailController.text.trim(),

        passwordController.text.trim(),

      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Login Successful",
          ),
        ),

      );

    }

    catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),

      );

    }

  }

  @override
  void dispose() {

    emailController.dispose();

    passwordController.dispose();

    super.dispose();

  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor: bgColor,

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            child: Padding(

              padding:
              const EdgeInsets.symmetric(
                horizontal: 20,
              ),

              child: Container(

                padding:
                const EdgeInsets.all(22),

                decoration: BoxDecoration(

                  color:
                  const Color(
                    0xff0B0D16,
                  ),

                  borderRadius:
                  BorderRadius.circular(
                    24,
                  ),

                  border: Border.all(

                    color:
                    const Color(
                      0xff7C4DFF,
                    ),

                    width: 1.5,

                  ),

                  boxShadow: [

                    BoxShadow(

                      color:
                      const Color(
                        0xff7C4DFF,
                      ).withOpacity(
                        0.35,
                      ),

                      blurRadius: 25,

                      spreadRadius: 1,

                    ),

                  ],

                ),

                child: Column(

                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                    Container(

                      height: 140,

                      width:
                      double.infinity,

                      decoration:
                      BoxDecoration(

                        borderRadius:
                        BorderRadius.circular(
                          16,
                        ),

                        image:
                        const DecorationImage(

                          image: AssetImage(
                            "assets/images/laptop.png",
                          ),

                          fit:
                          BoxFit.cover,

                        ),

                      ),

                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Icon(

                      Icons.laptop,

                      color:
                      Colors.white,

                      size: 36,

                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    const Text(

                      "LaptopHarbor",

                      style: TextStyle(

                        color:
                        Colors.white,

                        fontSize: 24,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(

                      "Welcome Back 👋",

                      style: TextStyle(

                        color:
                        Colors.grey
                            .shade300,

                        fontSize: 16,

                        fontWeight:
                        FontWeight.w600,

                      ),

                    ),

                    const SizedBox(
                      height: 25,
                    ),

                    CustomTextField(

                      controller:
                      emailController,

                      hint:
                      "Email",

                      icon:
                      Icons.email,

                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    CustomTextField(

                      controller:
                      passwordController,

                      hint:
                      "Password",

                      icon:
                      Icons.lock,

                      obscure: true,

                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    CustomButton(

                      text:
                      "Login",

                      onTap:
                      loginUser,

                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,

                      children: [

                        const Text(

                          "Don't have an account? ",

                          style:
                          TextStyle(
                            color:
                            Colors.grey,
                          ),

                        ),

                        GestureDetector(

                          onTap: () {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder:
                                    (context) =>
                                const SignupScreen(),

                              ),

                            );

                          },

                          child:
                          const Text(

                            "Sign Up",

                            style:
                            TextStyle(

                              color:
                              Color(
                                0xffB388FF,
                              ),

                              fontWeight:
                              FontWeight.bold,

                              decoration:
                              TextDecoration
                                  .underline,

                            ),

                          ),

                        ),

                      ],

                    ),

                  ],

                ),

              ),

            ),

          ),

        ),

      ),

    );

  }

}