import 'package:flutter/material.dart';

class GenTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final bool obscureText;
  final String labelText;
  final TextInputType inputType;

  const GenTextFormField(
      {super.key,
      required this.controller,
      this.obscureText = false,
      required this.labelText,
      required this.inputType});

  @override
  State<GenTextFormField> createState() => _GenTextFormFieldState();
}

class _GenTextFormFieldState extends State<GenTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.obscureText,
        decoration: InputDecoration(
            labelText: widget.labelText,
            border: InputBorder.none,
            fillColor: const Color(0xfff3f3f4),
            filled: true),
        keyboardType: widget.inputType,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter ${widget.labelText}';
          }
          return null;
        },
      ),
    );
  }
}
