//
// Character.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class Character: Node {
  @Export var profession: String = ""
  @Export var health: Int = 100

  @Callable
  func die() {
    self.health = 0
    GD.print("\(self.profession) died")
  }
}
