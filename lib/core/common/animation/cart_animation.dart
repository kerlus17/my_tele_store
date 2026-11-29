import 'package:flutter/material.dart';

/// 1. Put [FlyToCart.cartKey] on the cart tab (done in main_bottom_nav_bar).
/// 2. Call [FlyToCart.run] from the button's `onTap`.
class FlyToCart {
  FlyToCart._();

  static final GlobalKey cartKey = GlobalKey(debugLabel: 'cartTabKey');

  static final ValueNotifier<int> arrived = ValueNotifier<int>(0);

  static void run(
    BuildContext from, {
    required Widget flyer,
    double size = 30,
    Duration duration = const Duration(milliseconds: 750),
  }) {
    final startBox = from.findRenderObject();
    final endBox = cartKey.currentContext?.findRenderObject();
    if (startBox is! RenderBox ||
        endBox is! RenderBox ||
        !startBox.attached ||
        !endBox.attached) {
      return;
    }

    final start = startBox.localToGlobal(startBox.size.center(Offset.zero));
    final end = endBox.localToGlobal(endBox.size.center(Offset.zero));

    final overlay = Overlay.of(from, rootOverlay: true);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Flyer(
        start: start,
        end: end,
        size: size,
        duration: duration,
        onDone: () {
          entry.remove();
          arrived.value++;
        },
        child: flyer,
      ),
    );
    overlay.insert(entry);
  }
}

class _Flyer extends StatefulWidget {
  const _Flyer({
    required this.start,
    required this.end,
    required this.size,
    required this.duration,
    required this.onDone,
    required this.child,
  });

  final Offset start;
  final Offset end;
  final double size;
  final Duration duration;
  final VoidCallback onDone;
  final Widget child;

  @override
  State<_Flyer> createState() => _FlyerState();
}

class _FlyerState extends State<_Flyer> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    _c.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final control = Offset(
      (widget.start.dx + widget.end.dx) / 2,
      (widget.start.dy < widget.end.dy ? widget.start.dy : widget.end.dy) - 140,
    );

    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_c.value);
        final u = 1 - t;
        final p =
            widget.start * (u * u) +
            control * (2 * u * t) +
            widget.end * (t * t);
        final scale = 1 - 0.65 * t;
        final opacity = t > 0.85 ? (1 - t) / 0.15 : 1.0;

        return Positioned(
          left: p.dx - widget.size / 2,
          top: p.dy - widget.size / 2,
          width: widget.size,
          height: widget.size,
          child: IgnorePointer(
            child: Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: Transform.scale(scale: scale, child: child),
            ),
          ),
        );
      },
    );
  }
}
