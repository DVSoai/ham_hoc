import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';

class AuthFormField extends StatelessWidget {
  const AuthFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.onChanged,
    this.password = false,
    this.hidden = false,
    this.onVisibility,
    this.invalid = false,
    this.newPassword = false,
  });

  final TextEditingController controller;
  final String label;
  final VoidCallback onChanged;
  final bool password;
  final bool hidden;
  final VoidCallback? onVisibility;
  final bool invalid;
  final bool newPassword;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: invalid ? AppColors.error : AppColors.locked,
      ),
    );
    return TextField(
      controller: controller,
      obscureText: hidden,
      keyboardType: password
          ? TextInputType.visiblePassword
          : TextInputType.emailAddress,
      autocorrect: false,
      enableSuggestions: !password,
      autofillHints: [
        if (!password)
          AutofillHints.email
        else if (newPassword)
          AutofillHints.newPassword
        else
          AutofillHints.password,
      ],
      onChanged: (_) => onChanged(),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          password ? LucideIcons.lock : LucideIcons.mail,
          size: 21,
        ),
        suffixIcon: password
            ? IconButton(
                onPressed: onVisibility,
                tooltip: hidden ? 'Hiện mật khẩu' : 'Ẩn mật khẩu',
                icon: Icon(
                  hidden ? LucideIcons.eye : LucideIcons.eyeOff,
                  size: 20,
                ),
              )
            : null,
        filled: invalid,
        fillColor: AppColors.error.withAlpha(16),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(
            color: invalid ? AppColors.error : AppColors.indigo,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

class AuthOtpField extends StatefulWidget {
  const AuthOtpField({
    super.key,
    required this.controller,
    required this.onChanged,
  });
  final TextEditingController controller;
  final VoidCallback onChanged;

  @override
  State<AuthOtpField> createState() => _AuthOtpFieldState();
}

class _AuthOtpFieldState extends State<AuthOtpField> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 57,
    child: Stack(
      fit: StackFit.expand,
      children: [
        ValueListenableBuilder(
          valueListenable: widget.controller,
          builder: (context, value, _) => ExcludeSemantics(
            child: Row(
              spacing: 7,
              children: [
                for (var index = 0; index < 6; index++)
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: index == value.text.length
                              ? AppColors.indigo
                              : AppColors.locked,
                        ),
                      ),
                      child: Text(
                        index < value.text.length ? value.text[index] : '',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Semantics(
          label: 'Mã xác nhận 6 số',
          child: TextField(
            focusNode: _focus,
            controller: widget.controller,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.oneTimeCode],
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            onChanged: (_) => widget.onChanged(),
            showCursor: false,
            style: const TextStyle(color: Colors.transparent),
            decoration: const InputDecoration(
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
      ],
    ),
  );
}
