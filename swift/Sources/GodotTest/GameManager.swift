//
// GameManager.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class GameManager: Node {
  @Node("ScoreLabel") var scoreLabel: Label?
  
  var score: Int = 0

  var scoreString: String {
    return "Good luck\nYou've collected \(score) coins so far"
  }

  override func _ready() {
    if (scoreLabel == nil) {
      GD.pushError("This GameManager cannot find it's ScoreLabel")
    } else {
      scoreLabel?.text = self.scoreString
    }
  }

  @Callable
  func addPoint() {
    self.score += 1
    scoreLabel?.text = self.scoreString
  }
}
