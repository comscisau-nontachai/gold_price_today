import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingBackground extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final String? message;

  const LoadingBackground({super.key, required this.child, this.isLoading = false, this.message});

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return child;

    return Stack(
      children: [
        child,
        Positioned.fill( 
          child: Container(
            color: Colors.black.withValues(alpha: .1),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //const CircularProgressIndicator(),
                  Center(
                    child: Lottie.asset(width: 250, height: 250, "assets/images/loading_cat.json"),
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 12),
                    Text(message!, style: const TextStyle(color: Colors.white)),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
