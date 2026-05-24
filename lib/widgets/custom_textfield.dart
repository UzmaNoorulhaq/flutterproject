import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  final String hint;

  final IconData icon;

  final bool obscure;

  final TextEditingController? controller;

  const CustomTextField({

    super.key,

    required this.hint,

    required this.icon,

    this.obscure = false,

    this.controller,

  });

  @override
  Widget build(
      BuildContext context) {

    return Container(

      margin:
      const EdgeInsets.only(
        bottom: 18,
      ),

      child: TextField(

        controller: controller,

        obscureText: obscure,

        style:
        const TextStyle(
          color:
          Colors.white,
        ),

        decoration:
        InputDecoration(

          hintText: hint,

          hintStyle:
          TextStyle(
            color:
            Colors.grey,
          ),

          prefixIcon:
          Icon(

            icon,

            color:
            Colors.grey,

          ),

          suffixIcon:

          obscure

              ? const Icon(

                  Icons.visibility_off,

                  color:
                  Colors.grey,

                )

              : null,

          filled: true,

          fillColor:
          const Color(
            0xff1B1D29,
          ),

          border:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              12,
            ),

            borderSide:
            BorderSide.none,

          ),

          enabledBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              12,
            ),

            borderSide:
            BorderSide.none,

          ),

          focusedBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(
              12,
            ),

            borderSide:
            const BorderSide(

              color:
              Color(
                0xff7C4DFF,
              ),

              width: 1.5,

            ),

          ),

        ),

      ),

    );

  }

}