//
// Player.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class Player: CharacterBody2D {
  let speed: Double = 130.0
  let jumpVelocity: Float = -300.0

  @Node("AnimatedSprite2D") var animatedSprite: AnimatedSprite2D?

  var gravity: Double =
    ProjectSettings.getSetting(name: "physics/2d/default_gravity", defaultValue: nil)?.to() ?? 980.0

  override func _ready() {
    if animatedSprite == nil {
      GD.pushError("This Player has no AnimatedSprite2D node")
    }
  }

  override func _physicsProcess(delta: Double) {
    if !self.isOnFloor() {
      animatedSprite?.play(name: "jump")
      self.velocity.y += Float(gravity * delta)
    } else {
      if Input.isActionJustPressed(action: "jump") && self.isOnFloor() {
        self.velocity.y += jumpVelocity
      }

      let direction = Input.getAxis(negativeAction: "move_left", positiveAction: "move_right")

      if direction != 0.0 {
        animatedSprite?.play(name: "run")
        animatedSprite?.flipH = direction < 0
      } else {
        animatedSprite?.play(name: "idle")
      }

      self.velocity.x = Float(direction * speed)
    }

    self.moveAndSlide()
  }
}
