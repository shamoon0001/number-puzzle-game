import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/control_panel.dart';
import '../widgets/game_grid.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        final isFinishedAll = game.levelNumber == 3 && game.timeLeft <= 0;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Number Puzzle'),
            centerTitle: true,
          ),
          body: Column(
            children: const [
              ControlPanel(),
              Expanded(child: GameGrid()),
            ],
          ),
          bottomNavigationBar: _FooterBar(),
        );
      },
    );
  }
}

class _FooterBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    final done = (game.levelNumber == 3 && game.timeLeft <= 0);

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.black.withOpacity(0.06))),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                done
                    ? 'Game Over — Thanks for playing!'
                    : 'Match equal numbers or sum to 10',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            if (done)
              FilledButton(
                onPressed: () {
                  // quick restart hack: create a new provider instance by popping and pushing
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const GameScreen()),
                  );
                },
                child: const Text('Restart'),
              ),
          ],
        ),
      ),
    );
  }
}
