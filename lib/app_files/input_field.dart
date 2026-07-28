import 'package:flutter/material.dart';

class InputField extends StatefulWidget {
  final String hint;
  final TextEditingController editingController;
  final Function(String)? stateRefresh;

  const InputField({
    required this.hint,
    required this.editingController,
    this.stateRefresh,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.editingController,
      onChanged: widget.stateRefresh,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "This field is required";
        }
        if (widget.hint.toLowerCase().contains("email")) {
          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
          if (!emailRegex.hasMatch(value)) {
            return "Enter a valid email";
          }
        }


        if (widget.hint.toLowerCase().contains("phone")) {
          final phoneRegex = RegExp(r'^[0-9]+$');

          if (!phoneRegex.hasMatch(value)) {
            return "Phone must contain only numbers";
          }
          if (value.length < 10) {
            return "Phone number is too short";
          }
        }
        return null;
      },

      style: TextStyle(
        color: Color(0xffE2F4F6),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: Color(0xffE2F4F6),
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    // widget.editingController.dispose();
  }
}
