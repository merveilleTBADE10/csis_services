import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/utils.dart';

Widget buildFormField({
  required TextEditingController controller,
  required String hintText,
  required String? Function(String?) validator,
  int maxLines = 1,
  TextInputType keyboardType = TextInputType.text,
}) {
  // Style de bordure par défaut
  const OutlineInputBorder defaultBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    borderSide: BorderSide(color: Color(0xFFF5F7FA), width: 0),
  );

  // Style de bordure en cas de focus
  const OutlineInputBorder focusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    borderSide: BorderSide(color: primaryBlue, width: 2),
  );

  return Padding(
    padding: const EdgeInsets.only(bottom: 20.0),
    child: TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: GoogleFonts.poppins(fontSize: 15, color: Colors.black87),
      validator: validator,

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500),

        fillColor: const Color(0xFFF5F7FA),
        filled: true,

        errorStyle: const TextStyle(height: 0, fontSize: 0),

        // Styles de bordure
        border: defaultBorder,
        enabledBorder: defaultBorder,

        errorBorder: defaultBorder,

        focusedBorder: focusedBorder,
        focusedErrorBorder: focusedBorder,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
      ),
    ),
  );
}
