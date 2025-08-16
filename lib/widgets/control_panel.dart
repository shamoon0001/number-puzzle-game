import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class ControlPanel extends StatelessWidget {
  const ControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.07),
        border: Border(
          bottom: BorderSide(color: Colors.indigo.withOpacity(0.15)),
        ),
      ),
      child: Row(
        children: [
          _chip('Level ${game.levelNumber}'),
          const SizedBox(width: 8),
          _chip('Time ${game.timeLeft}s'),
          const Spacer(),
          Text('Add Row left: ${game.addsLeft}',
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: game.addsLeft > 0 ? game.addRow : null,
            child: const Text('Add Row'),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.indigo.withOpacity(0.25)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
