import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../therapist_auth_palette.dart';

class TherapistOtpInput extends StatefulWidget {
  const TherapistOtpInput({required this.onChanged, super.key});

  final ValueChanged<String> onChanged;

  @override
  State<TherapistOtpInput> createState() => _TherapistOtpInputState();
}

class _TherapistOtpInputState extends State<TherapistOtpInput> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  String get _code => _controllers.map((controller) => controller.text).join();

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(4, (_) => TextEditingController());
    _focusNodes = List.generate(4, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _handleChange(int index, String value) {
    if (value.isNotEmpty && index < _focusNodes.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    widget.onChanged(_code);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < _controllers.length; index++) ...[
          Expanded(
            child: SizedBox(
              height: 50,
              child: TextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                textInputAction: index == 3
                    ? TextInputAction.done
                    : TextInputAction.next,
                textAlign: TextAlign.center,
                maxLength: 1,
                style: const TextStyle(
                  color: TherapistAuthPalette.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  counterText: '',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) => _handleChange(index, value),
              ),
            ),
          ),
          if (index < _controllers.length - 1) const SizedBox(width: 9),
        ],
      ],
    );
  }
}
