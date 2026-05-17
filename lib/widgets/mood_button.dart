import 'package:flutter/material.dart';
import 'package:mood_tracker/utils/app_colors.dart';

class MoodButton extends StatefulWidget {
  final String title;
  final Widget child;
  final Color shadowColor;
  final Color textColor;
  final VoidCallback onTap;

  const MoodButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.child,
    required this.shadowColor,
    required this.textColor,
  });

  @override
  State<MoodButton> createState() => _MoodButtonState();
}

class _MoodButtonState extends State<MoodButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          hoverColor: AppColors.transparent,
          focusColor: AppColors.transparent,
          splashColor: AppColors.transparent,
          borderRadius: BorderRadius.circular(80),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.shadowColor.withValues(
                        alpha: _isHovered ? 0.5 : 0.3,
                      ),
                      blurRadius: _isHovered ? 20 : 10,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.shadowColor.withValues(alpha: 0.2),
                      ),
                    ),
                    widget.child,
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: _isHovered ? widget.textColor : AppColors.bodyText,
                  fontFamily: 'Inter',
                ),
                child: Text(widget.title),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
