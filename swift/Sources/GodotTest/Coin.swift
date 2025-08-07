//
// Coin.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class Coin: Area2D {
  @Node("%GameManager") var gameManager: GameManager?
  @Node("AnimationPlayer") var animationPlayer: AnimationPlayer?

  override func _ready() {
    if gameManager == nil {
      GD.pushError("This Coin cannot access the GameManager")
    }
    if animationPlayer == nil {
      GD.pushError("This Coin can't find it's AnimationPlayer")
    }
    self.bodyEntered.connect { node in
      self.gameManager?.addPoint()
      self.animationPlayer?.play(name: "pickup")
    }
  }
}
