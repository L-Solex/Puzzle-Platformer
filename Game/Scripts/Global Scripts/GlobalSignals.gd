extends Node

var coin_counter: int = 0
var player_health: int = 3
var player_lives: int = 3

signal increase_coin_count
signal play_coin_sfx
signal decrease_health
signal increase_health
signal button_activated
signal button_deactivated

signal update_inventory_ui
signal remove_key_ui
