import 'package:flutter/material.dart';
import '../models/cell_model.dart';

class GridCell extends StatelessWidget {
  final Cell cell;
  final bool selected;
  final bool shaking;
  final bool pulsing;
  final VoidCallback onTap;

  const GridCell({
    super.key,
    required this.cell,
    required this.selected,
    required this.shaking,
    required this.pulsing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Colors
    final baseColor = cell.matched
        ? Colors.grey.withOpacity(0.35)
        : Colors.indigoAccent;
    final borderColor = selected ? Colors.amber : Colors.white.withOpacity(0.6);

    // Simple shake via TweenAnimationBuilder on horizontal offset
    final shakeOffset = shaking ? 6.0 : 0.0;
    final flashColor = shaking ? Colors.red.withOpacity(0.25) : Colors.transparent;

    return GestureDetector(
      onTap: cell.value != 0 ? onTap : null,
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 120),
        tween: Tween(begin: 0, end: shakeOffset),
        builder: (context, dx, child) {
          return Transform.translate(
            offset: Offset(dx, 0),
            child: AnimatedScale(
              duration: const Duration(milliseconds: 150),
              scale: pulsing ? 1.08 : 1.0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: borderColor,
                    width: selected ? 2 : 1,
                  ),
                  boxShadow: [
                    if (selected && !cell.matched)
                      const BoxShadow(blurRadius: 6, spreadRadius: 1),
                  ],
                ),
                alignment: Alignment.center,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Center(
                      child: Text(
                        cell.value == 0 ? '' : '${cell.value}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(cell.matched ? 0.6 : 1),
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    // quick red flash overlay on invalid
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      decoration: BoxDecoration(
                        color: flashColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
