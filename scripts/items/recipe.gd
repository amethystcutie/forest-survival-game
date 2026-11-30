class_name Recipe
extends Resource

enum CraftingStations {
	NONE
}

@export var output: ItemStack
@export var ingredients: Array[ItemStack]
@export var at: CraftingStations

func can_craft() -> bool:
	if at == CraftingStations.NONE:
		if Global.player.inventory.has_all(ingredients):
			return true
	return false

func craft() -> void:
	if can_craft():
		for ing in ingredients:
			print("%sx %s" % [ing.count, ing.item.name])
			Global.player.inventory.take(ing.copy())
		Global.player.inventory.add(output)
