extends Node

var player: CharacterBody2D = null
var coins_collected = 0
var bombs_collected = 1
signal coin_changed
signal bomb_changed

func collect_coin(value: int):
	coins_collected += value
	coin_changed.emit()

func collect_bomb(num: int):
	bombs_collected += num
	bomb_changed.emit()

func consume_bomb():
	bombs_collected -= 1
	bomb_changed.emit()

func consume_coin(price):
	coins_collected -= price
	coin_changed.emit()

func reset():
	coins_collected = 0
	bombs_collected = 1
