@tool
class_name ItemLabel
extends HBoxContainer

@export var stack: ItemStack
@export var font_size := 16
@export var show_name := false

var label: Label
var img: TextureRect

func _ready() -> void:
	update_label()

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		update_label()
	else:
		process_mode = Node.PROCESS_MODE_DISABLED
	
func update_label() -> void:
	for child in get_children():
		if child != label and child != img:
			child.queue_free()
	
	if not label:
		label = Label.new()
		add_child(label)
	if not img:
		img = TextureRect.new()
		add_child(img)
	
	if stack:
		if ItemStack.this_is_empty(stack): return
		
		if show_name:
			label.text = "%s (%d)" % [stack.item.name, stack.count]
			tooltip_text = ""
		else:
			label.text = str(stack.count)
			tooltip_text = "%s (%d)" % [stack.item.name, stack.count]
		
		img.texture = stack.item.texture
		
	label.add_theme_font_size_override("font_size", font_size)
	img.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	size = Vector2.ZERO
