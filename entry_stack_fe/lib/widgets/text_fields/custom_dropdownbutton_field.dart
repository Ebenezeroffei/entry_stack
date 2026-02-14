// import 'package:entry_stack/extensions/extensions.dart';
// import 'package:flutter/material.dart';

// class CustomDropdownbuttonField extends StatelessWidget {
//   final List<Map<String, String>> items;
//   final TextEditingController controller;
//   final String label;
//   final String? helperText;
//   final String? placeholder;
//   final bool isRequired;

//   const CustomDropdownbuttonField({
//     super.key,
//     required this.items,
//     required this.controller,
//     required this.label,
//     this.helperText,
//     this.placeholder,
//     this.isRequired = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     String? validator(value) {
//       if (isRequired == true && (value == null || value.isEmpty)) {
//         return 'This field is required';
//       }
//       return null;
//     }

//     return Column(
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: context.textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.w600,
//               ),
//             ).alignLeft().padB(5),
//             if (isRequired == true)
//               Text(
//                 "*",
//                 style: context.textTheme.bodyLarge?.copyWith(color: Colors.red),
//               ).alignLeft().padL(3),
//           ],
//         ),
//         DropdownButtonFormField<String>(
//           autovalidateMode: AutovalidateMode.onUnfocus,
//           initialValue: controller.text.isNotEmpty ? controller.text : null,
//           decoration: InputDecoration(
//             hintStyle: context.textTheme.bodyLarge?.copyWith(
//               color: Colors.grey.shade500,
//             ),
//             helper: helperText != null ? Text(helperText!) : null,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(5),
//               borderSide: BorderSide(width: 1),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderSide: BorderSide(
//                 width: 2,
//                 color: Theme.of(context).colorScheme.primary,
//               ),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: Colors.red.shade700, width: 2),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: Colors.red.shade700),
//             ),
//             contentPadding: const EdgeInsets.symmetric(
//               vertical: 16.0,
//               horizontal: 12.0,
//             ),
//           ),
//           hint: placeholder != null ? Text(placeholder!) : null,
//           items: items.map((item) {
//             return DropdownMenuItem<String>(
//               value: item['value'],
//               child: Text(item['label']!),
//             );
//           }).toList(),
//           onChanged: (newValue) {
//             controller.text = newValue ?? '';
//           },
//           validator: validator,
//         ),
//       ],
//     ).padT(25);
//   }
// }

import 'package:entry_stack/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomDropdownbuttonField extends StatelessWidget {
  final List<Map<String, String>> items;
  final TextEditingController controller;
  final String label;
  final String? helperText;
  final String? placeholder;
  final bool isRequired;

  const CustomDropdownbuttonField({
    super.key,
    required this.items,
    required this.controller,
    required this.label,
    this.helperText,
    this.placeholder,
    this.isRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Modern Label Style (Consistent with other fields)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: RichText(
              text: TextSpan(
                text: label,
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface.withOpacity(0.8),
                  letterSpacing: 0.2,
                ),
                children: [
                  if (isRequired)
                    const TextSpan(
                      text: " *",
                      style: TextStyle(color: Colors.redAccent),
                    ),
                ],
              ),
            ),
          ),

          DropdownButtonFormField<String>(
            autovalidateMode: AutovalidateMode.onUnfocus,
            value: controller.text.isNotEmpty ? controller.text : null,
            icon: Icon(
              Icons.expand_more_rounded,
              color: colorScheme.onSurface.withOpacity(0.6),
            ),
            elevation: 2,
            borderRadius: BorderRadius.circular(12), // Radius of the popup menu
            dropdownColor: colorScheme.surface,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: colorScheme.onSurface,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: colorScheme.surfaceVariant.withOpacity(0.3),
              hintText: placeholder,
              hintStyle: TextStyle(
                color: colorScheme.onSurface.withOpacity(0.4),
              ),
              helperText: helperText,

              // Standardized EntryStack Borders
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: colorScheme.outline.withOpacity(0.2),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colorScheme.primary, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.redAccent, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 16,
              ),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item['value'],
                child: Text(item['label']!),
              );
            }).toList(),
            onChanged: (newValue) {
              controller.text = newValue ?? '';
            },
            validator: (value) {
              if (isRequired && (value == null || value.isEmpty)) {
                return 'This field is required';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
