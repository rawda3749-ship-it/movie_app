import 'package:flutter/material.dart';
import '../../models/onboarding_data.dart';
import 'background_widgets.dart';

class BackgroundImage extends StatelessWidget {
  final BackgroundType type;

  const BackgroundImage({Key? key, required this.type}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case BackgroundType.movieCollage:
        return const MovieCollageBackground();
      case BackgroundType.underwater:
        return const UnderwaterBackground();
      case BackgroundType.explosion:
        return const ExplosionBackground();
      case BackgroundType.neonPurple:
        return const NeonPurpleBackground();
      case BackgroundType.actionRed:
        return const ActionRedBackground();
      case BackgroundType.wartime:
        return const WartimeBackground();
    }
  }
}
