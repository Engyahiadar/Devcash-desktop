import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isPassword;
  final ValueNotifier<bool>? visibilityNotifier;
  final int? maxLength;
  final bool digitsOnly;       // new: only allow digits
  final int? maxDigits;        // new: limit digits
  final String? Function(String)? validator;
  final ValueNotifier<String?> errorNotifier;
  final VoidCallback? onEditingComplete;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.focusNode,
    this.isPassword = false,
    this.visibilityNotifier,
    this.maxLength,
    this.digitsOnly = false,
    this.maxDigits,
    this.validator,
    required this.errorNotifier,
    this.onEditingComplete,
  });

  @override
  Widget build(BuildContext context) {
    const golden = Color(0xFFF8CE4E);

    return ValueListenableBuilder<String?>(
      valueListenable: errorNotifier,
      builder: (context, errorText, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: visibilityNotifier ?? ValueNotifier(true),
          builder: (context, isVisible, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Focus(
                  focusNode: focusNode,
                  child: Builder(
                    builder: (context) {
                      final hasFocus = Focus.of(context).hasFocus;
                      return TextFormField(
                        controller: controller,
                        obscureText: isPassword && !isVisible,
                        maxLength: maxLength,
                        keyboardType: digitsOnly ? TextInputType.number : null,
                        inputFormatters: [
                          if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
                          if (digitsOnly && maxDigits != null)
                            LengthLimitingTextInputFormatter(maxDigits),
                        ],
                        onEditingComplete: onEditingComplete,
                        onChanged: (value) {
                          if (validator != null) {
                            errorNotifier.value = validator!(value);
                          }
                        },
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: Colors.white,
                          hintText: hint,
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3),
                            borderSide: BorderSide(
                              color: errorText != null ? (hasFocus ? golden : Colors.red) : Colors.grey.shade400,
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3),
                            borderSide: BorderSide(
                              color: hasFocus ? golden : (errorText != null ? Colors.red : golden),
                              width: 1,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3),
                            borderSide: const BorderSide(color: Colors.red, width: 1),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(3),
                            borderSide: const BorderSide(color: golden, width: 2),
                          ),
                          errorText: errorText,
                          suffixIcon: isPassword
                              ? IconButton(
                            icon: Icon(
                              isVisible ? Icons.visibility : Icons.visibility_off,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              visibilityNotifier?.value = !(visibilityNotifier?.value ?? false);
                            },
                          )
                              : null,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
