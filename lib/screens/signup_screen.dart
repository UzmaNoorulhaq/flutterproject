import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'login_screen.dart';
import '../services/auth_services.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final AuthService auth =
      AuthService();

  final Color bgColor =
      const Color(0xff0B0D16);

  Future signupUser() async {

    try {

      await auth.signup(

        emailController.text.trim(),

        passwordController.text.trim(),

      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Account Created",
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

                    const Icon(

                      Icons.laptop,

                      color:
                      Colors.white,

                      size: 40,

                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    const Text(

                      "LaptopHarbor",

                      style: TextStyle(

                        color:
                        Colors.white,

                        fontSize: 26,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(

                      "Create Your Account",

                      style: TextStyle(

                        color:
                        Colors.grey
                            .shade300,

                        fontSize: 18,

                        fontWeight:
                        FontWeight.w600,

                      ),

                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const CustomTextField(

                      hint:
                      "Full Name",

                      icon:
                      Icons.person,

                    ),

                    const SizedBox(
                      height: 12,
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
                      height: 12,
                    ),

                    const CustomTextField(

                      hint:
                      "Confirm Password",

                      icon:
                      Icons.lock_outline,

                      obscure: true,

                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    CustomButton(

                      text:
                      "Create Account",

                      onTap:
                      signupUser,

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

                          "Already have an account? ",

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
                                const LoginScreen(),

                              ),

                            );

                          },

                          child:
                          const Text(

                            "Sign In",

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