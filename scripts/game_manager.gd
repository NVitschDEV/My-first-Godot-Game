extends Node

var coins = 0

@onready var label: Label = $Label
@onready var label_2: Label = $Label2

func coincounter():
	coins += 1
	label.text = 'Coins: ' + str(coins)
