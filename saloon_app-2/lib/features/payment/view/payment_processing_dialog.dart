import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../../../utils/constants/app_strings/local_storage_key_strings.dart';

class PaymentProcessingDialog extends StatefulWidget {
  const PaymentProcessingDialog({super.key});

  @override
  State<PaymentProcessingDialog> createState() => _PaymentProcessingDialogState();
}

class _PaymentProcessingDialogState extends State<PaymentProcessingDialog> with SingleTickerProviderStateMixin {
  bool isSuccess = false;

  @override
  void initState() {
    super.initState();
    // Simulate payment processing explicitly for 3 seconds per custom request
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          isSuccess = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: animation,
                child: child,
              ),
            );
          },
          child: isSuccess ? _buildSuccessState() : _buildProcessingState(),
        ),
      ),
    );
  }

  Widget _buildProcessingState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      key: const ValueKey('processing'),
      children: [
        // Lottie-style custom pure smooth implicit circular loading animation (replicates loty visual cleanly)
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: AppColors.primaryBlueColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlueColor.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 2,
              )
            ],
          ),
          alignment: Alignment.center,
          child: const SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 4,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Processing Your Payment...",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Please wait while we complete your\ntransaction.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[500],
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _buildSuccessState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      key: const ValueKey('success'),
      children: [
        // Custom interactive scaling animation block mimicking lottie checkmark completely securely 
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 800),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: child,
            );
          },
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.primaryBlueColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlueColor.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                )
              ],
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 50),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Your salon appointment is\nconfirmed!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Thank you for your payment. We look\nforward to seeing you soon.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[500],
            height: 1.4,
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
               // Close dialogue natively
               Navigator.of(context).pop();
               context.push(AppRoutes.receiptScreen);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlueColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: const Text("View Receipt", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: () {
               LocalStorageKeyStrings.appNavKey.currentContext!.push(AppRoutes.homeScreen);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primaryBlueColor, width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Back to Home", style: TextStyle(color: AppColors.primaryBlueColor, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}
