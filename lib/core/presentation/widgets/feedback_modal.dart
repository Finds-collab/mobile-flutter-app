import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/labeled_input.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/modal_pill.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeedbackModal extends StatefulWidget {
  const FeedbackModal({
    required this.onSubmit,
    required this.onDismiss,
    super.key,
  });

  final Future<void> Function({
    required String email,
    required String name,
    required String message,
  }) onSubmit;
  final VoidCallback onDismiss;

  @override
  State<FeedbackModal> createState() => _FeedbackModalState();
}

class _FeedbackModalState extends State<FeedbackModal> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      await widget.onSubmit(
        email: _emailController.text.trim(),
        name: _nameController.text.trim(),
        message: _messageController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thank you for your feedback!'),
            backgroundColor: AppColors.iconLemon,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send feedback: ${e}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    return null;
  }

  String? _validateMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please share your feedback';
    }
    if (value.length < 10) {
      return 'Please provide more details';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.white.withOpacity(0.25),
                AppColors.whiteShade1.withOpacity(0.15),
              ],
            ),
            border: Border.all(
              color: AppColors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.all(24).dg,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const ModalPill(),
                        24.verticalSpace,
                        const AppText(
                          text: 'Share Your Feedback',
                          size: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                          textAlign: TextAlign.center,
                        ),
                        8.verticalSpace,
                        const AppText(
                          text: "We'd love to hear your thoughts!",
                          size: 14,
                          color: AppColors.grey3,
                          textAlign: TextAlign.center,
                        ),
                        24.verticalSpace,
                        LabeledInputField(
                          label: 'Name',
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          placeholder: const Text('Enter your name'),
                          validator: _validateName,
                          onChanged: (_) {},
                        ),
                        16.verticalSpace,
                        LabeledInputField(
                          label: 'Email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          placeholder: const Text('Enter your email'),
                          validator: _validateEmail,
                          onChanged: (_) {},
                        ),
                        16.verticalSpace,
                        LabeledInputField(
                          label: 'Feedback',
                          controller: _messageController,
                          placeholder: const Text('Tell us what you think...'),
                          maxLines: 5,
                          minLines: 3,
                          validator: _validateMessage,
                          onChanged: (_) {},
                          maxLength: 500,
                        ),
                        24.verticalSpace,
                        CustomButton(
                          title: 'Submit Feedback',
                          onPressed: _isSubmitting ? null : _handleSubmit,
                          isLoading: _isSubmitting,
                        ),
                        12.verticalSpace,
                        TextButton(
                          onPressed: widget.onDismiss,
                          child: const AppText(
                            text: 'Maybe later',
                            size: 14,
                            color: AppColors.grey3,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

