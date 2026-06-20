import 'package:flutter/material.dart';

double sW(BuildContext context) => MediaQuery.of(context).size.width;
double sH(BuildContext context) => MediaQuery.of(context).size.height;

Widget spaceHeight(dynamic val) =>
    SizedBox(height: double.parse(val.toString()));
SizedBox spaceWidth(dynamic val) =>
    SizedBox(width: double.parse(val.toString()));

Widget empty() => SizedBox();

Widget itemEmpty(BuildContext context, txt, {isCenter = true}) => Column(
  spacing: 20,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    isCenter ? spaceHeight(sH(context) / 3) : empty(),
    Center(child: Text(txt)),
  ],
);

bool isTab(BuildContext context) =>
    sW(context) >= 700 && sW(context) <= 1200 ? true : false;

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Widget scafoldLoading() => const Scaffold(
  body: Center(child: CircularProgressIndicator(strokeWidth: 1)),
);

Widget loading() => Center(
  child: SizedBox(
    height: 22,
    width: 22,
    child: CircularProgressIndicator(
      strokeWidth: .5,
      color: Color.fromARGB(255, 225, 86, 86),
    ),
  ),
);

void showToast(
  BuildContext context, {
  required String message,
  isSuceess = false,
}) {
  final overlay = Overlay.of(context);

  late final OverlayEntry overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (context) => _ToastWidget(
      message: message,
      isSuccess: isSuceess,
      onDismiss: () => overlayEntry.remove(),
    ),
  );

  overlay.insert(overlayEntry);
}

class _ToastWidget extends StatefulWidget {
  final String message;
  final bool isSuccess;
  final VoidCallback onDismiss;

  const _ToastWidget({
    required this.message,
    required this.isSuccess,
    required this.onDismiss,
  });

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _slideAnimation = Tween<double>(
      begin: 60,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _controller.reverse().then((_) => widget.onDismiss());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 80,
      left: 20,
      right: 20,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _slideAnimation.value),
          child: Opacity(opacity: _fadeAnimation.value, child: child),
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: widget.isSuccess
                  ? const Color(0xFF1A1A2E)
                  : const Color(0xFF2D1B30),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: widget.isSuccess
                        ? const Color(0xFF4ADE80).withValues(alpha: 0.2)
                        : const Color(0xFFFF6B6B).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.isSuccess
                        ? Icons.check_rounded
                        : Icons.error_outline_rounded,
                    color: widget.isSuccess
                        ? const Color(0xFF4ADE80)
                        : const Color(0xFFFF6B6B),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    widget.message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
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
