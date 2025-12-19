import 'package:flutter/material.dart';

class AnimatedCounter extends StatefulWidget {
  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;

  const AnimatedCounter({
    Key? key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
  }) : super(key: key);

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with TickerProviderStateMixin {
  late int _currentValue;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  late AnimationController _colorController;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;

    // Scale animation
    _scaleController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2)
        .chain(CurveTween(curve: Curves.elasticOut))
        .animate(_scaleController);

    // Color animation
    _colorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _colorAnimation = ColorTween(
      begin: widget.primaryColor ?? Colors.blue,
      end: Colors.red,
    ).animate(_colorController);
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  void _increment() {
    if (_currentValue < widget.maxValue) {
      setState(() {
        _currentValue++;
      });
      _scaleController.forward(from: 0).then((_) => _scaleController.reverse());

      if (_currentValue == widget.maxValue) {
        _colorController.forward();
      }
    }
  }

  void _decrement() {
    if (_currentValue > 0) {
      setState(() {
        _currentValue--;
      });
      _scaleController.forward(from: 0).then((_) => _scaleController.reverse());

      if (_currentValue < widget.maxValue) {
        _colorController.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Animated value with scale & color
        AnimatedBuilder(
          animation: Listenable.merge([_scaleController, _colorController]),
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Text(
                '$_currentValue',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _colorAnimation.value,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        // Progress indicator
        TweenAnimationBuilder<double>(
          tween: Tween<double>(
              begin: 0.0, end: _currentValue / widget.maxValue),
          duration: widget.animationDuration,
          builder: (context, value, child) {
            return LinearProgressIndicator(
              value: value,
              backgroundColor: Colors.grey.shade300,
              color: _colorAnimation.value,
              minHeight: 8,
            );
          },
        ),
        const SizedBox(height: 16),

        // Buttons with bounce effect
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _bounceButton(
              icon: Icons.remove,
              onPressed: _decrement,
            ),
            const SizedBox(width: 32),
            _bounceButton(
              icon: Icons.add,
              onPressed: _increment,
            ),
          ],
        ),
      ],
    );
  }

  Widget _bounceButton({required IconData icon, required VoidCallback onPressed}) {
    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.elasticOut,
        child: Container(
          decoration: BoxDecoration(
            color: widget.primaryColor ?? Colors.blue,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(16),
          child: Icon(icon, color: Colors.white, size: 32),
        ),
      ),
    );
  }
}
