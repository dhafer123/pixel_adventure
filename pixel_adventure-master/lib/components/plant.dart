import 'dart:async';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:pixel_adventure/components/player.dart';
import 'package:pixel_adventure/pixel_adventure.dart';

enum State { idle, attack, hit }

class Plant extends SpriteAnimationGroupComponent<State>
    with HasGameRef<PixelAdventure>, CollisionCallbacks {
  final double offNeg;
  final double offPos;
  Plant({
    super.position,
    super.size,
    this.offNeg = 0,
    this.offPos = 0,
  });

  static const stepTime = 0.05;
  static const tileSize = 16;
  static const bulletSpeed = 150.0;
  static const attackRange = 100.0;
  static const _bounceHeight = 260.0; // Range within which the plant will attack
  final textureSize = Vector2(44, 42); // Size of the plant sprites
  bool isAttacking = false;
  bool gotStomped = false;

  late final Player player;
  late final SpriteAnimation _idleAnimation;
  late final SpriteAnimation _attackAnimation;
  late final SpriteAnimation _hitAnimation;

  @override
  FutureOr<void> onLoad() {
    // debugMode = true;
    player = game.player;

    // Add hitbox for the plant
    add(
      RectangleHitbox(
        position: Vector2(4, 6),
        size: Vector2(36, 36), // Adjust hitbox size as needed
      ),
    );

    _loadAllAnimations();
    return super.onLoad();
  }
  void _loadAllAnimations() {
    _idleAnimation = _spriteAnimation('Idle', 11);
    _attackAnimation = _spriteAnimation('Attack', 8);
    _hitAnimation = _spriteAnimation('Hit', 5)..loop = false;

    animations = {
      State.idle: _idleAnimation,
      State.attack: _attackAnimation,
      State.hit: _hitAnimation,
    };

    current = State.idle;
  }

  SpriteAnimation _spriteAnimation(String state, int amount) {
    return SpriteAnimation.fromFrameData(
      game.images.fromCache('Enemies/Plant/$state (44x42).png'),
      SpriteAnimationData.sequenced(
        amount: amount,
        stepTime: stepTime,
        textureSize: textureSize,
      ),
    );
  }
    }