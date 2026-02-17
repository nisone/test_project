import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view/widgets/course_payment_sheet.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:pay_with_paystack/pay_with_paystack.dart';
import 'package:uuid/uuid.dart';

class UnlockCourseBottomSheet extends StatefulWidget {
  const UnlockCourseBottomSheet({
    required this.courseBloc,
    required this.course,
    super.key,
  });

  final LmsCourseModel course;
  final CourseBloc courseBloc;

  static Future<void> show(
    BuildContext context,
    LmsCourseModel course, {
    required CourseBloc courseBloc,
  }) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UnlockCourseBottomSheet(
        course: course,
        courseBloc: courseBloc,
      ),
    );
  }

  @override
  State<UnlockCourseBottomSheet> createState() =>
      _UnlockCourseBottomSheetState();
}

class _UnlockCourseBottomSheetState extends State<UnlockCourseBottomSheet> {
  late final WalletBloc _walletBloc;
  bool _isWalletProcessing = false;
  bool _isPaystackProcessing = false;

  @override
  void initState() {
    super.initState();
    _walletBloc = getIt<WalletBloc>();
    _walletBloc.add(const WalletEvent.checkHasPin());
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onPayWithWallet() {
    final hasPin = _walletBloc.state.hasPin ?? false;
    Navigator.pop(context);
    CoursePaymentSheet.show(
      context: context,
      course: widget.course,
      courseBloc: widget.courseBloc,
      hasPin: hasPin,
      onSuccess: () {
        // Refresh course data to show enrolled status
        widget.courseBloc.add(CourseEvent.getCourse(widget.course.id));
      },
    );
  }

  Future<void> _onPayWithPaystack() async {
    setState(() => _isPaystackProcessing = true);

    String callbackUrl = 'https://naijaimpact.app/paystack';
    bool isTransactionCompleted = false;

    // Generate unique reference
    final uniqueTransRef =
        'CRS_${widget.course.id}_${const Uuid().v4()}_${DateTime.now().millisecondsSinceEpoch}';

    debugPrint('Generated course payment reference: $uniqueTransRef');

    try {
      // Get current user's email from auth
      final userEmail =
          authProfileNotifier.value?.email ??
          sessionNotifier.value?.user.email ??
          '';

      await PayWithPayStack().now(
        context: context,
        secretKey: dotenv.get('PAYSTACK_SECRET_KEY'),
        customerEmail: userEmail.isNotEmpty
            ? userEmail
            : 'user@naijaimpact.app',
        reference: uniqueTransRef,
        callbackUrl: callbackUrl,
        currency: 'NGN',
        paymentChannel: ['mobile_money', 'card', 'ussd', 'bank_transfer'],
        amount: widget.course.amount,
        transactionCompleted: (data) {
          debugPrint('Course payment completed: $data');
          isTransactionCompleted = true;
        },
        transactionNotCompleted: (data) {
          debugPrint('Course payment not completed: $data');
          isTransactionCompleted = false;
        },
      );

      await Future.delayed(const Duration(seconds: 1));

      if (isTransactionCompleted && mounted) {
        // After Paystack success, enroll the user in the course
        _enrollUserAfterPayment(uniqueTransRef);
      } else if (mounted) {
        setState(() => _isPaystackProcessing = false);
        AppSnackBar.showFailureSnackBar(
          context,
          'Payment was not completed',
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isPaystackProcessing = false);
        AppSnackBar.showFailureSnackBar(
          context,
          'Payment failed: $e',
        );
      }
    }
  }

  Future<void> _enrollUserAfterPayment(String reference) async {
    if (!mounted) return;

    // Close the bottom sheet first
    Navigator.pop(context);

    // Show success message
    AppSnackBar.showSuccessSnackBar(
      context,
      'Payment successful! Enrolling you in the course...',
    );

    // Enroll the user
    widget.courseBloc.add(
      CourseEvent.enrollInCourse(
        widget.course.id,
        onSuccess: () {
          // Refresh course data
          widget.courseBloc.add(CourseEvent.getCourse(widget.course.id));
          AppSnackBar.showSuccessSnackBar(
            context,
            'Successfully enrolled in ${widget.course.title}!',
          );
        },
        onFailure: () {
          AppSnackBar.showFailureSnackBar(
            context,
            'Enrollment failed. Please contact support with reference: $reference',
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: theme.surface.withValues(alpha: 0.65),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              top: 5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header (Handle + Close + Title)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 4,
                      width: 40,
                      decoration: BoxDecoration(
                        color: theme.onSurfaceVariant.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
                12.toVert,
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Close Button (Left)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton.filled(
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: theme.surfaceDim,
                        ),
                        color: theme.onSurface,
                        icon: const Icon(Icons.close),
                      ),
                    ),
                    // Title (Center)
                    const AppText(
                      text: 'Unlock Course',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),

                32.toVert,

                // Course Info
                AppText(
                  text: widget.course.title,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                16.toVert,
                AppText(
                  text: widget.course.amount.toNaira,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),

                66.toVert,

                // Buttons
                AppButton.primaryButton(
                  context: context,
                  text: 'Pay with Wallet',
                  isLoading: _isWalletProcessing,
                  onPressed: _onPayWithWallet,
                ),
                12.toVert,
                AppButton.outlinedButton(
                  context: context,
                  text: 'Pay with Paystack',
                  backgroundColor: theme.inverseSurface,
                  foregroundColor: theme.onInverseSurface,
                  isLoading: _isPaystackProcessing,
                  onPressed: _onPayWithPaystack,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
