import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:pixel_adventure/pixel_adventure.dart';

class Previous extends SpriteComponent with HasGameRef<PixelAdventure>, CollisionCallbacks {
  Previous({
    required super.position,
    required super.size,
  });

  @override
  FutureOr<void> onLoad() async {
    debugMode = false ; 
    priority = -1;
    // Load the spike sprite
    sprite = await Sprite.load('Menu/Buttons/Previous.png');
    return super.onLoad();
  }
}