import 'package:entry_stack/extensions/context_extension.dart';
import 'package:entry_stack/extensions/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';

class CustomPhoneNumberField extends StatelessWidget {
  final bool? isRequired;
  final TextEditingController phoneNumberController;
  final TextEditingController? countryController;

  const CustomPhoneNumberField({
    super.key,
    required this.phoneNumberController,
    this.isRequired = true,
    this.countryController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Phone Number",
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ).alignLeft().padB(5),
            if (isRequired == true)
              Text(
                "*",
                style: context.textTheme.bodyLarge?.copyWith(color: Colors.red),
              ).alignLeft().padL(3),
          ],
        ),
        IntlPhoneField(
          initialValue: phoneNumberController.text,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 2,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red.shade700, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red.shade700),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 12.0,
            ),
          ),
          autovalidateMode: AutovalidateMode.onUnfocus,
          cursorWidth: 1,
          initialCountryCode: 'GH',
          invalidMessage: "Invalid phone number",
          onCountryChanged: (country) {
            if (countryController != null) {
              countryController?.text = country.name;
            }
          },
          onChanged: (phone) {
            phoneNumberController.text = phone.completeNumber;
          },
        ),
      ],
    ).padT(25);
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_intl_phone_field/flutter_intl_phone_field.dart';
// import 'package:google_fonts/google_fonts.dart';

// // Assuming these extensions exist in your project
// import 'package:entry_stack/extensions/context_extension.dart';

// class CustomPhoneNumberField extends StatelessWidget {
//   final bool? isRequired;
//   final TextEditingController phoneNumberController;
//   final TextEditingController? countryController;

//   const CustomPhoneNumberField({
//     super.key,
//     required this.phoneNumberController,
//     this.isRequired = true,
//     this.countryController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Padding(
//       padding: const EdgeInsets.only(top: 25),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Modern Label Style (Matching CustomTextfield)
//           Padding(
//             padding: const EdgeInsets.only(left: 4, bottom: 8),
//             child: RichText(
//               text: TextSpan(
//                 text: "Phone Number",
//                 style: context.textTheme.bodyLarge?.copyWith(
//                   fontWeight: FontWeight.w700,
//                   color: colorScheme.onSurface.withOpacity(0.8),
//                   letterSpacing: 0.2,
//                 ),
//                 children: [
//                   if (isRequired == true)
//                     const TextSpan(
//                       text: " *",
//                       style: TextStyle(color: Colors.redAccent),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           IntlPhoneField(
//             initialValue: phoneNumberController.text,
//             style: GoogleFonts.inter(
//               fontWeight: FontWeight.w500,
//               fontSize: 16,
//               color: colorScheme.onSurface,
//             ),
//             dropdownTextStyle: GoogleFonts.inter(
//               fontWeight: FontWeight.w500,
//               fontSize: 15,
//             ),
//             // Updated Decoration for "The EntryStack Feel"
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: colorScheme.surfaceVariant.withOpacity(0.3),
//               hintText: 'Phone Number',
//               hintStyle: TextStyle(color: colorScheme.onSurface.withOpacity(0.4)),
//               counterText: "", // Hide the character counter for a cleaner look
              
//               // Custom borders matching your theme
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.2)),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(color: colorScheme.primary, width: 2),
//               ),
//               errorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Colors.redAccent, width: 1),
//               ),
//               focusedErrorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Colors.redAccent, width: 2),
//               ),
//               contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
//             ),
            
//             autovalidateMode: AutovalidateMode.onUnfocus,
//             cursorWidth: 1,
//             cursorColor: colorScheme.primary,
//             initialCountryCode: 'GH',
//             invalidMessage: "Invalid phone number", // Corrected property name
            
//             // Picker styling
//             dropdownIconPosition: IconPosition.trailing,
//             dropdownIcon: Icon(
//               Icons.arrow_drop_down,
//               color: colorScheme.onSurface.withOpacity(0.6),
//             ),
//             flagsButtonPadding: const EdgeInsets.only(left: 8),

//             onCountryChanged: (country) {
//               if (countryController != null) {
//                 countryController?.text = country.name;
//               }
//             },
//             onChanged: (phone) {
//               phoneNumberController.text = phone.completeNumber;
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }