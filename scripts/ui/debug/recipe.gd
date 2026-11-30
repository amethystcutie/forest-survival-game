extends HBoxContainer

@export var recipe: Recipe

@export var output_slot_style: StyleBox
@export var output_slot_hover_style: StyleBox
@export var output_slot_disabled_style: StyleBox

@export var disable := false

func _ready() -> void:
	$ContainerSlot/TextureRect.texture = recipe.output.item.texture
	$ContainerSlot/Label.text = str(recipe.output.count)
	$ContainerSlot.tooltip_text = "%s (%d)" % [recipe.output.item.name, recipe.output.count]
	
	for ingredient in recipe.ingredients:
		var label = ItemLabel.new()
		label.stack = ingredient
		$HFlowContainer.add_child(label)
	
	$ContainerSlot.pressed.connect(func(): if recipe.can_craft(): recipe.craft())
	$ContainerSlot.mouse_entered.connect(func(): if !disable: $ContainerSlot/Panel.add_theme_stylebox_override("panel", output_slot_hover_style))
	$ContainerSlot.mouse_exited.connect(func(): if !disable: $ContainerSlot/Panel.add_theme_stylebox_override("panel", output_slot_style))

func _process(_delta: float) -> void:
	disable = !recipe.can_craft()
	if disable: $ContainerSlot/Panel.add_theme_stylebox_override("panel", output_slot_disabled_style)
	else: $ContainerSlot/Panel.add_theme_stylebox_override("panel", output_slot_style)
