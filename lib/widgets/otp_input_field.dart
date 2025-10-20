import 'package:flutter/material.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class OtpInputField extends StatefulWidget {
  final int length;
  final void Function(String) onCompleted;
  final double boxSize;
  final double borderRadius;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color fillColor;

  const OtpInputField({
    super.key,
    this.length = 6,
    required this.onCompleted,
    this.boxSize = 50,
    this.borderRadius = 8,
    this.borderColor = AppColors.blue,
    this.focusedBorderColor = AppColors.primary,
    this.fillColor = AppColors.white,
  });

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  late List<TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(widget.length, (_) => TextEditingController());
  }

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(widget.length, (index) {
        return SizedBox(
          width: widget.boxSize,
          height: widget.boxSize,
          child: _SingleOtpBox(
            index: index,
            length: widget.length,
            controller: controllers[index],
            borderRadius: widget.borderRadius,
            borderColor: widget.borderColor,
            focusedBorderColor: widget.focusedBorderColor,
            fillColor: widget.fillColor,
            onCompleted: widget.onCompleted,
            parentControllers: controllers,
          ),
        );
      }),
    );
  }
}
class _SingleOtpBox extends StatefulWidget {
  final int index;
  final int length;
  final TextEditingController controller;
  final double borderRadius;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color fillColor;
  final void Function(String) onCompleted;
  final List<TextEditingController> parentControllers;

  const _SingleOtpBox({
    required this.index,
    required this.length,
    required this.controller,
    required this.borderRadius,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.fillColor,
    required this.onCompleted,
    required this.parentControllers,
  });

  @override
  State<_SingleOtpBox> createState() => _SingleOtpBoxState();
}

class _SingleOtpBoxState extends State<_SingleOtpBox> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      focusNode: _focusNode,
      textAlign: TextAlign.center,
      maxLength: 1,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        counterText: "",
        filled: true,
        fillColor: widget.fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.focusedBorderColor, width: 2),
        ),
      ),
      onChanged: (value) {
        if (value.isNotEmpty) {
          if (widget.index < widget.length - 1) {
            FocusScope.of(context).nextFocus();
          } else {
            FocusScope.of(context).unfocus();
            String otp =
                widget.parentControllers.map((c) => c.text).join();
            widget.onCompleted(otp); 
          }
        }
      },
    );
  }
}
