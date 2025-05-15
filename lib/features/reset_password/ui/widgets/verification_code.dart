
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_field.dart';

class VerificationCodeInput extends StatefulWidget {
  final List<TextEditingController> controllers;
  final bool hasError;
  const VerificationCodeInput({
    super.key,
    required this.controllers,
    this.hasError = false,
  });

  @override
  State<VerificationCodeInput> createState() => _VerificationCodeInputState();
}

class _VerificationCodeInputState extends State<VerificationCodeInput> {
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(widget.controllers.length, (_) => FocusNode());

    // Setup listeners for text input to handle auto-navigation
    for (int i = 0; i < widget.controllers.length; i++) {
      widget.controllers[i].addListener(() {
        if (widget.controllers[i].text.isNotEmpty &&
            i < widget.controllers.length - 1) {
          _focusNodes[i + 1].requestFocus();
        }
      });
    }

    // Setup key listeners for backspace navigation
    for (int i = 1; i < _focusNodes.length; i++) {
      final index = i;
      _focusNodes[i].onKeyEvent = (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            widget.controllers[index].text.isEmpty) {
          _focusNodes[index - 1].requestFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      };
    }

    // Auto-focus first field
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        widget.controllers.length,
            (index) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(
                right: index != widget.controllers.length - 1 ? 5 : 0),
            child: AppTextFormField(
              keyboardType: TextInputType.number,
              controller: widget.controllers[index],
              focusNode: _focusNodes[index],
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly,
              ],
              validator: (value) => null,
              colorEnabledBorder:
              widget.hasError ? Colors.red : ColorsManager.white,
              colorErrorBorder: Colors.red,
              colorFocusedBorder:
              widget.hasError ? Colors.red : ColorsManager.white,
              backgroundColor: ColorsManager.primaryColor,
              inputTextStyle: TextStyles.titleButton,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
