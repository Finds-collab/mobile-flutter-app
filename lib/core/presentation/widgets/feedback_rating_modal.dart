import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/labeled_input.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum FeedbackRating {
  thumbsUp,
  thumbsDown,
  none,
}

class FeedbackRatingModal extends StatefulWidget {
  const FeedbackRatingModal({
    required this.onSubmit,
    required this.onDismiss,
    super.key,
  });

  final Future<void> Function({
    required String email,
    required String message,
  }) onSubmit;
  final VoidCallback onDismiss;

  @override
  State<FeedbackRatingModal> createState() => _FeedbackRatingModalState();
}

class _FeedbackRatingModalState extends State<FeedbackRatingModal> {
  FeedbackRating _selectedRating = FeedbackRating.none;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_selectedRating == FeedbackRating.thumbsDown) {
      if (!_formKey.currentState!.validate()) {
        return;
      }
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      if (_selectedRating == FeedbackRating.thumbsDown) {
        await widget.onSubmit(
          email: _emailController.text.trim(),
          message: _messageController.text.trim(),
        );
      } else {
        // For thumbs up, just send a simple positive feedback
        await widget.onSubmit(
          email: 'feedback@finds.ai',
          message: 'Positive feedback - User clicked thumbs up',
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _selectedRating == FeedbackRating.thumbsUp
                  ? 'Thank you for your feedback!'
                  : 'We appreciate your feedback and will work on improvements!',
            ),
            backgroundColor: AppColors.iconLemon,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send feedback: $e'),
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

  String? _validateMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please tell us what we can improve';
    }
    if (value.trim().length < 10) {
      return 'Please provide more details (at least 10 characters)';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: EdgeInsets.all(24.w),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                AppText(
                  text: 'How did we do?',
                  size: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                  textAlign: TextAlign.center,
                ),
                24.verticalSpace,

                // Thumbs up/down selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Thumbs Up
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = FeedbackRating.thumbsUp;
                        });
                      },
                      child: Container(
                        width: 80.w,
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: _selectedRating == FeedbackRating.thumbsUp
                              ? AppColors.iconLemon.withOpacity(0.2)
                              : AppColors.grey1,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedRating == FeedbackRating.thumbsUp
                                ? AppColors.iconLemon
                                : AppColors.grey3,
                            width: _selectedRating == FeedbackRating.thumbsUp
                                ? 3
                                : 1,
                          ),
                        ),
                        child: Icon(
                          Icons.thumb_up,
                          size: 40.sp,
                          color: _selectedRating == FeedbackRating.thumbsUp
                              ? AppColors.iconLemon
                              : AppColors.grey3,
                        ),
                      ),
                    ),
                    32.horizontalSpace,
                    // Thumbs Down
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = FeedbackRating.thumbsDown;
                        });
                      },
                      child: Container(
                        width: 80.w,
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: _selectedRating == FeedbackRating.thumbsDown
                              ? Colors.red.withOpacity(0.2)
                              : AppColors.grey1,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedRating == FeedbackRating.thumbsDown
                                ? Colors.red
                                : AppColors.grey3,
                            width: _selectedRating == FeedbackRating.thumbsDown
                                ? 3
                                : 1,
                          ),
                        ),
                        child: Icon(
                          Icons.thumb_down,
                          size: 40.sp,
                          color: _selectedRating == FeedbackRating.thumbsDown
                              ? Colors.red
                              : AppColors.grey3,
                        ),
                      ),
                    ),
                  ],
                ),
                24.verticalSpace,

                // Show form fields only when thumbs down is selected
                if (_selectedRating == FeedbackRating.thumbsDown) ...[
                  LabeledInputField(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: _validateEmail,
                    hintText: 'your.email@example.com',
                    onChanged: (value) {},
                  ),
                  16.verticalSpace,
                  LabeledInputField(
                    label: 'Feedback',
                    controller: _messageController,
                    keyboardType: TextInputType.multiline,
                    maxLines: 4,
                    validator: _validateMessage,
                    hintText: 'What can we improve?',
                    onChanged: (value) {},
                  ),
                  24.verticalSpace,
                ],

                // Submit button
                SizedBox(
                  height: 50.h,
                  child: CustomButton(
                    onPressed:
                        _selectedRating == FeedbackRating.none || _isSubmitting
                            ? null
                            : _handleSubmit,
                    title: _isSubmitting ? 'Sending...' : 'Submit',
                  ),
                ),
                12.verticalSpace,

                // Cancel button
                TextButton(
                  onPressed: _isSubmitting
                      ? null
                      : () {
                          widget.onDismiss();
                          Navigator.of(context).pop();
                        },
                  child: AppText(
                    text: 'Cancel',
                    size: 14,
                    color: AppColors.grey3,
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

