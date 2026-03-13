import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:pixel_adventure/pixel_adventure.dart';

class Spike extends SpriteComponent with HasGameRef<PixelAdventure>, CollisionCallbacks {
  Spike({
    required super.position,
    required super.size,
  });

  @override
  FutureOr<void> onLoad() async {
    //debugMode = true ; 
    priority = -1;
    add(
      RectangleHitbox(
        position: Vector2(4, 6),
        size: Vector2(20, 24),
      ),
    );

    // Load the spike sprite
    sprite = await Sprite.load('Traps/Spikes/Idle.png');
    return super.onLoad();
  }

 
}
