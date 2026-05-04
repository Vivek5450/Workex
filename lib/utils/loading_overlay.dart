  // loading_overlay.dart
  import 'package:flutter/material.dart';

  class LoadingOverlay extends StatefulWidget {
    const LoadingOverlay({
      super.key,
      required this.child,
      required this.showLoader
    });

    final Widget child;
    final bool showLoader;

    static _LoadingOverlayState of(BuildContext context) {
      return context.findAncestorStateOfType<_LoadingOverlayState>()!;
    }

    @override
    State<LoadingOverlay> createState() => _LoadingOverlayState();
  }

  class _LoadingOverlayState extends State<LoadingOverlay> {
    @override
    Widget build(BuildContext context) {
      return Stack(
        children: <Widget>[
          widget.child,
          if (widget.showLoader)
            const Opacity(
              opacity: 0.8,
              child: ModalBarrier(dismissible: false, color: Colors.black),
            ),
          if (widget.showLoader)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      );
    }
  }
