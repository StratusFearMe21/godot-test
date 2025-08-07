//
// Enemy.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class Enemy: Node2D {
  @Node("RayCastLeft") var rayCastLeft: RayCast2D?
  @Node("RayCastRight") var rayCastRight: RayCast2D?
  @Node("AnimatedSprite2D") var animatedSprite: AnimatedSprite2D?

  let speed: Double = 60.0
  var direction: Double = 1.0

  override func _ready() {
    if (self.rayCastLeft == nil) {
      GD.pushError("This enemy has no RayCastLeft node")
    }
    if (self.rayCastRight == nil) {
      GD.pushError("This enemy has no RayCastRight node")
    }
    if (self.animatedSprite == nil) {
      GD.pushError("This enemy has no AnimatedSprite2D node")
    }
  }

  override func _process(delta: Double) {
    if self.rayCastRight?.isColliding() ?? false {
      self.direction = -1
      self.animatedSprite?.flipH = true
    }
    if self.rayCastLeft?.isColliding() ?? false {
      self.direction = 1
      self.animatedSprite?.flipH = false
    }

    self.position.x += Float(direction * speed * delta)
  }
}
