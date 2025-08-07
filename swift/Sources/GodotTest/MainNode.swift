//
// Main.swift
//
// Created by Isaac Mills (08/06/25)
//

import SwiftGodot

@Godot
class MainNode: Node {
  @Node("Label") var label: Label?
  @Node("Player/Weapon") var playerWeapon: Sprite2D?

  @Signal var leveledUp: SignalWithArguments<String>
  @Signal var healthChanged: SignalWithArguments<Int>

  enum Alignment: Int, CaseIterable {
    case ally = 1
    case neutral = 0
    case enemy = -1
  }

  struct Player {
    var level: Int
    var health: Int
    var alignment: Alignment
  }

  private var _health: Int = 100
  var health: Int {
    get {
      return _health
    }
    set(newValue) {
      _health = max(0, min(newValue, 100))
      self.healthChanged.emit(_health)
    }
  }
  var chance: Double = 0.2
  var chancePct: Double {
    get {
      chance * 100
    }
    set(newValue) {
      chance = newValue / 100.0
    }
  }
  var xp: Int = 0
  var items: [String] = ["Potion", "Feather", "Stolen harp"]
  @Export var unitAlignment: Alignment = Alignment.ally
  @Export var player: Node2D?
  @Export var characterToKill: Character?
  var players: [String: Player] = [
    "Crook": Player(level: 1, health: 80, alignment: Alignment.enemy),
    "Villain": Player(level: 50, health: 500, alignment: Alignment.enemy),
    "Boss": Player(level: 100, health: 500, alignment: Alignment.enemy),
  ]

  override func _ready() {
    if self.label == nil {
      GD.pushError("This MainNode could not find it's Label")
    }
    if self.playerWeapon == nil {
      GD.pushError("This MainNode could not find the player's weapon")
    }
    if self.player == nil {
      GD.pushError("No player was attached to this MainNode")
    }
    self.label?.text = "Hello, world!"
    self.label?.modulate = Color.green

    self.health = 40
    self.health = 20 + 30
    self.health += 20
    self.health -= 10
    self.health *= 4
    self.health /= 2

    GD.print(self.health)

    GD.print(self.add(num1: 3, num2: 8))
    GD.print(self.add(num1: 245, num2: 111))

    var result = self.add(num1: 3, num2: 5)
    result = self.add(num1: result, num2: 10)
    GD.print(result)

    let roll = GD.randf()
    if roll <= 0.8 {
      GD.print("You found a common item")
    } else {
      GD.print("You found a rare item")
    }

    let characterHeight = GD.randiRange(from: 140, to: 210)
    GD.print("Your character is \(characterHeight) FEET tall 🇺🇸🦅")

    GD.print("\(self.items[0])")

    self.items[1] = "Smelly sock"
    self.items[2] = "Staff"

    self.items.remove(at: 1)
    self.items.append("Overpowered sword")

    for item in self.items {
      if item.count > 6 {
        GD.print(item)
      }
    }

    var glass = 0.0
    while glass < 0.5 {
      glass += GD.randfRange(from: 0.01, to: 0.2)
      if glass > 0.2 {
        break
      }
      GD.print("\(glass)")
    }

    GD.print("The glass is now half full")
    self.players["Villain"]?.level = 50
    self.players["Dwayne"] = Player(level: 1, health: 999, alignment: Alignment.ally)
    self.players["Dwayne"]?.level = 999

    for (username, score) in self.players {
      GD.print("\(username): \(score)")
    }

    if self.unitAlignment == Alignment.enemy {
      GD.print("You are not welcome here")
    } else {
      GD.print("Welcome")
    }

    GD.print(Alignment.enemy.rawValue)

    switch self.unitAlignment {
    case .ally:
      GD.print("Hello, friend!")
    case .neutral:
      GD.print("I come in piece!")
    case .enemy:
      GD.print("Taste my wrath!")
    default:
      GD.print("Who art thou?")
    }

    GD.print(self.playerWeapon?.getPath())

    self.leveledUp.connect(self._on_leveled_up)

    self.health = -150

    GD.print(self.chancePct)
    self.chance = 0.6
    GD.print(self.chancePct)
    self.chancePct = 40.0
    GD.print(self.chancePct)
  }

  override func _input(event: InputEvent) {
    if event.isActionPressed(action: "my_action") {
      self.label?.modulate = Color.red
      self.health -= 20

      if self.health <= 0 {
        self.health = 0
        GD.print("You died")
      } else if self.health < 50 {
        GD.print("You are injured")
      } else {
        GD.print("You are healthy")
      }

      GD.print(self.health)
      self.jump()
    }
    if event.isActionReleased(action: "my_action") {
      self.label?.modulate = Color.green
    }
  }

  @Callable
  func _on_button_pressed() {
    GD.print("MONEY")
  }

  @Callable
  func _on_timer_timeout() {
    self.xp += 5
    GD.print(self.xp)
    if xp >= 20 {
      self.xp = 0
      self.leveledUp.emit("DING!")
    }
  }

  @Callable
  func _on_leveled_up(_ msg: String) {
    GD.print(msg)
  }

  @Callable
  func _on_health_changed(_ new_health: Int) {
    GD.print(new_health)
  }

  func jump() {
    GD.print("JUMP!")
  }

  func add(num1: Int, num2: Int) -> Int {
    let result = num1 + num2
    return result
  }
}
