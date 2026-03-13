import 'dart:async';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:pixel_adventure/components/player.dart';
import 'package:pixel_adventure/pixel_adventure.dart';

enum State { idle1, idle2, spikesout, hit }

class Turtle extends SpriteAnimationGroupComponent<State>
    with HasGameRef<PixelAdventure>, CollisionCallbacks {
  final double offNeg;
  final double offPos;
  Turtle({
    super.position,
    super.size,
    this.offNeg = 0,
    this.offPos = 0,
  });

  static const stepTime = 0.05;
  static const tileSize = 16;
  static const _bounceHeight = 260.0;
  final textureSize = Vector2(44, 26); // Updated texture size
  bool gotStomped = false;
  late final Player player;
  late final SpriteAnimation _idle1Animation;
  late final SpriteAnimation _idle2Animation;
  late final SpriteAnimation _spikesoutAnimation;
  late final SpriteAnimation _hitAnimation;

  @override
  FutureOr<void> onLoad() {
    //debugMode = true;
    player = game.player;

    add(
      RectangleHitbox(
        position: Vector2(6, 6),
        size: Vector2(35, 26),
      ),
    );
    _loadAllAnimations();
    return super.onLoad();
  }

  @override
  void update(double dt) {
    if (!gotStomped) {
      _updateState();
    }
    super.update(dt);
  }

  void _loadAllAnimations() {
    _idle1Animation = _spriteAnimation('Idle 1', 14);
    _idle2Animation = _spriteAnimation('Idle 2', 14);
    _spikesoutAnimation = _spriteAnimation('Spikes out', 8);
    _hitAnimation = _spriteAnimation('Hit', 5)..loop = false;

    animations = {
      State.idle1: _idle1Animation,
      State.idle2: _idle2Animation,
      State.spikesout: _spikesoutAnimation,
      State.hit: _hitAnimation,
    };
    current = State.idle2; // Start with idle2 state
  }

  SpriteAnimation _spriteAnimation(String state, int amount) {
    return SpriteAnimation.fromFrameData(
      game.images.fromCache('Enemies/Turtle/$state (44x26).png'),
      SpriteAnimationData.sequenced(
        amount: amount,
        stepTime: stepTime,
        textureSize: textureSize,
      ),
    );
  }

  bool playerInRange() {
    return player.x >= position.x - offNeg * tileSize &&
        player.x <= position.x + offPos * tileSize &&
        player.y + player.height > position.y &&
        player.y < position.y + height;
  }

  void _updateState() {
    if (playerInRange()) {
      current = State.spikesout; // Player is in range, activate spikesout
    } else {
      current = State.idle2; // Player left range, go back to idle2
    }
  }

  void collidedWithPlayer() async {
    if (player.velocity.y > 0 && player.y + player.height > position.y) {
      if (game.playSounds) {
        FlameAudio.play('bounce.wav', volume: game.soundVolume);
      }
      gotStomped = true;
      current = State.hit;
      player.velocity.y = -_bounceHeight;
      await animationTicker?.completed;
      removeFromParent();
    } else {
      player.collidedwithEnemy();
    }
  }
}