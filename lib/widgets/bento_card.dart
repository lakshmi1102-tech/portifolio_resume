import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BentoCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double borderRadius;
  final bool enableSpotlight;

  const BentoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24.0),
    this.onTap,
    this.backgroundColor,
    this.borderRadius = 16.0,
    this.enableSpotlight = true,
  });

  @override
  State<BentoCard> createState() => _BentoCardState();
}

class _BentoCardState extends State<BentoCard> {
  bool _isHovered = false;
  Offset? _mousePosition;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final defaultBg = isDark 
        ? AppColors.darkSurfaceContainerLowest 
        : AppColors.surfaceContainerLowest;
        
    final outlineColor = isDark
        ? AppColors.darkOutlineVariant
        : AppColors.outlineVariant;

    // Use primary indigo for light mode spotlight, inversePrimary for dark mode spotlight
    final spotlightColor = isDark ? AppColors.inversePrimary : AppColors.primary;

    return MouseRegion(
      onEnter: (event) => setState(() {
        _isHovered = true;
        _mousePosition = event.localPosition;
      }),
      onHover: (event) => setState(() {
        _mousePosition = event.localPosition;
      }),
      onExit: (_) => setState(() {
        _isHovered = false;
        _mousePosition = null;
      }),
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? defaultBg,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(
            color: outlineColor,
            width: 1.0,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: isDark 
                    ? Colors.black.withValues(alpha: 0.4)
                    : const Color(0xFF1E293B).withValues(alpha: 0.05),
                offset: const Offset(0, 12),
                blurRadius: 20.0,
                spreadRadius: -4.0,
              )
            else
              const BoxShadow(
                color: Colors.transparent,
                offset: Offset.zero,
                blurRadius: 0,
              ),
          ],
        ),
        transform: _isHovered 
            ? Matrix4.translationValues(0.0, -4.0, 0.0) 
            : Matrix4.identity(),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: Stack(
              children: [
                // Cursor spotlight tracking background
                if (widget.enableSpotlight && _isHovered && _mousePosition != null)
                  Positioned.fill(
                    child: CustomPaint(
                      painter: SpotlightPainter(
                        mousePosition: _mousePosition!,
                        color: spotlightColor,
                      ),
                    ),
                  ),
                
                // Card Child Content
                Padding(
                  padding: widget.padding,
                  child: widget.child,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SpotlightPainter extends CustomPainter {
  final Offset mousePosition;
  final Color color;

  SpotlightPainter({required this.mousePosition, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.08),
          color.withValues(alpha: 0.0),
        ],
        radius: 0.6,
      ).createShader(Rect.fromCircle(center: mousePosition, radius: 180.0));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant SpotlightPainter oldDelegate) {
    return oldDelegate.mousePosition != mousePosition || oldDelegate.color != color;
  }
}
