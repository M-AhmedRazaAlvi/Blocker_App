import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AppLoading extends StatelessWidget {
  final Widget child;
  final bool inAsyncCall;
  final bool applyPopScope;
  final Function(bool, Object?)? onPopInvokedWithResult;
  final double blurSigma;

  const AppLoading({
    super.key,
    required this.child,
    required this.inAsyncCall,
    this.applyPopScope = false,
    this.blurSigma = 5.0,
    this.onPopInvokedWithResult,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: applyPopScope ? !inAsyncCall : true,
      child: Stack(
        children: [
          child,
          if (inAsyncCall) ...[
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
                child: Container(color: Colors.black.withValues(alpha: 0.4)),
              ),
            ),
            const Center(child: LoadingWidget()),
          ],
        ],
      ),
    );
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
    this.size = 50,
    this.gradient = const LinearGradient(
      colors: [Color(0xFFFF4A91), Color(0xFFFF7777), Color(0xFF0200A4)],
    ),
  });

  final double size;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ShaderMask(
        shaderCallback: (bounds) => gradient.createShader(bounds),
        child: LoadingAnimationWidget.fourRotatingDots(
          color: Color(0xFFFF4A91),
          size: size,
        ),
      ),
    );
  }
}
