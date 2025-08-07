//
// KillZone.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class KillZone: Area2D {
  @Node("Timer") var timer: Timer?

  override func _ready() {
    if self.timer == nil {
      GD.pushError("Timer in killzone was not found")
      return
    }
    self.bodyEntered.connect { player in
      Engine.timeScale = 0.5
      player?.getNode(path: "CollisionShape2D")?.queueFree()
      self.timer?.start()
    }
    self.timer?.timeout.connect {
      Engine.timeScale = 1.0
      self.getTree()?.reloadCurrentScene()
    }
  }
}
