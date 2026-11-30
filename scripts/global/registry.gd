extends Node

@export var items: Array[Item]
@export var recipes: Array[Recipe]

func _ready() -> void:
	items.assign(load_folder("res://registry/items"))
	recipes.assign(load_folder("res://registry/recipes"))
	
func load_folder(path: String):
	var resources: Array[Resource] = []
	path = path.path_join("")
	for entry in ResourceLoader.list_directory(path):
		if entry.ends_with("/"): 
			resources.append_array(load_folder(path.path_join(entry)))
			continue
		var res := ResourceLoader.load(path.path_join(entry))
		if res != null: resources.append(res)
	return resources
