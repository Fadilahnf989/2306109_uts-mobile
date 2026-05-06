import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  final Color _primaryColor = const Color(0xFF1A7A7A);
  final Color _bgColor = const Color(0xFFEEF5F5);

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: _primaryColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red),
            ),
            errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Guard's Identification\nCheck",
                  style: GoogleFonts.bubblegumSans(
                    textStyle: TextStyle(fontSize: 36, color: _primaryColor, height: 1.2),
                  ),
                ),
                const SizedBox(height: 36),
                _buildField(
                  label: 'State Your Name',
                  hint: 'Identify yourself, traveler..',
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    return null;
                  },
                ),
                _buildField(
                  label: 'Level of Attainment',
                  hint: 'Show us the fruits of your labor...',
                  controller: _levelController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    final level = int.tryParse(value);
                    if (level == null || level < 0) {
                      return 'Your Level cannot be a negative value.';
                    }
                    return null;
                  },
                ),
                _buildField(
                  label: 'Guild Rank',
                  hint: 'What is your place among the adventurers?',
                  controller: _rankController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Fa-f]')),
                    LengthLimitingTextInputFormatter(1),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    final validRanks = ['A', 'B', 'C', 'D', 'E', 'F'];
                    if (!validRanks.contains(value.toUpperCase())) {
                      return 'The Guild only recognizes ranks from A through F.';
                    }
                    return null;
                  },
                ),
                _buildField(
                  label: 'Job Class',
                  hint: 'Tell us your path to glory...',
                  controller: _jobController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushReplacementNamed(
                          context,
                          '/',
                          arguments: {
                            'name': _nameController.text.trim(),
                            'level': _levelController.text.trim(),
                            'rank': _rankController.text.trim().toUpperCase(),
                            'job': _jobController.text.trim(),
                          },
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      'Access the Guild',
                      style: GoogleFonts.bubblegumSans(textStyle: const TextStyle(fontSize: 18)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}