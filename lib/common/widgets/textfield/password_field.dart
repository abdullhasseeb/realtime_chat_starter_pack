import 'package:flutter/material.dart';
import 'package:realtime_chat/common/widgets/textfield/textfield.dart';

import '../../../utils/validators/validators.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller
  });

  final TextEditingController controller;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return UPTextField(
      controller: widget.controller,
      obscureText: _obscureText,
      textInputAction: TextInputAction.done,
      autofillHints: [AutofillHints.password],
      onFieldSubmitted: (value) => FocusManager.instance.primaryFocus?.unfocus(),
      hintText: 'Enter your password',
      suffixIcon: IconButton(
          onPressed: () => setState(() {
            _obscureText = !_obscureText;
          }),
          icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off)
      ),
      validator: UPFieldValidators.password,
    );
  }
}