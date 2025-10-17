import 'package:flutter/material.dart';

class ClickableWidget extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale; // 按压时的缩放
  final double opacity;// 按压时的透明度
  final bool enabled;
  final int debounceTime;// ms

  const ClickableWidget({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.opacity = 1,
    this.scale = 0.95,
    this.enabled = true,
    this.debounceTime = 200,
  });

  @override
  State<ClickableWidget> createState() => _GoshGestureDetectorState();
}

class _GoshGestureDetectorState extends State<ClickableWidget> {
  bool _isPressed = false;
  int _lastClickTime = 0;

  @override
  Widget build(BuildContext context) {
    if(!widget.enabled){
      return Container(child: widget.child,);
    }
    return GestureDetector(
      onTap: (){
        if (widget.debounceTime > 0) {
          final now = DateTime.now().millisecondsSinceEpoch;
          if (now - _lastClickTime < widget.debounceTime) {
            return;
          }
          _lastClickTime = now;
        }

        Future.delayed(const Duration(milliseconds: 150),(){
          widget.onTap?.call();
        });
      },
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _updatePressedState(true),
      onTapUp: (_) => _updatePressedState(false),
      onTapCancel: () => _updatePressedState(false),
      behavior: HitTestBehavior.translucent, // 确保点击区域生效
      child: AnimatedOpacity(
        opacity: _isPressed ? widget.opacity : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedScale(
          scale: _isPressed ? widget.scale : 1.0,
          duration: const Duration(milliseconds: 150),
          child: widget.child,
        ),
      ),
    );
  }

  Future<void> _updatePressedState(bool isPressed) async {
    if(!isPressed){
      await Future.delayed(const Duration(milliseconds: 100),(){});
    }
    if (!mounted) return;
    setState(() {
      _isPressed = isPressed;
    });
  }
}