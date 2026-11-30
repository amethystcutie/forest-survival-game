extends Control

@export var recipe_scene: PackedScene

func _ready() -> void:
	for recipe in Registry.recipes:
		var listing := recipe_scene.instantiate()
		listing.recipe = recipe
		$MarginContainer/ScrollContainer/VBoxContainer.add_child(listing)
	
func _process(_delta: float) -> void:
	visible = Global.player.inv_open
