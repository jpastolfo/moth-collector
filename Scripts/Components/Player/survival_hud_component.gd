class_name SurvivalHudComponent extends CanvasLayer

@export var inventory: InventoryComponent
@export var health: HealthComponent
@export var weapons: WeaponComponent
@export var crafting: CraftingComponent

var _status_label: Label
var _stats_label: Label
var _inventory_panel: PanelContainer
var _inventory_summary: Label
var _inventory_grid: InventoryGridView
var _recipe_label: Label
var _status_message := ""
var _status_expiry := 0


func _ready() -> void:
	_build_ui()
	if inventory != null:
		inventory.inventory_changed.connect(_refresh_inventory)
		inventory.item_added.connect(_on_item_added)
		inventory.item_discarded.connect(_on_item_discarded)
		inventory.notification.connect(show_status)
	if health != null:
		health.health_changed.connect(_on_health_changed)
	if weapons != null:
		weapons.weapon_changed.connect(_on_weapon_changed)
		weapons.status_message.connect(show_status)
	if crafting != null:
		crafting.craft_failed.connect(show_status)
	_refresh_inventory()
	_refresh_stats()


func toggle_inventory() -> void:
	if _inventory_panel != null:
		_inventory_panel.visible = not _inventory_panel.visible


func is_inventory_open() -> bool:
	return _inventory_panel != null and _inventory_panel.visible


func show_status(message: String) -> void:
	_status_message = message
	_status_expiry = Time.get_ticks_msec() + 2500
	_update_status_label()


func _process(_delta: float) -> void:
	if Time.get_ticks_msec() >= _status_expiry and not _status_message.is_empty():
		_status_message = ""
		_update_status_label()


func _build_ui() -> void:
	_stats_label = Label.new()
	_stats_label.position = Vector2(16, 12)
	add_child(_stats_label)

	_status_label = Label.new()
	_status_label.position = Vector2(16, 38)
	add_child(_status_label)

	_inventory_panel = PanelContainer.new()
	_inventory_panel.position = Vector2(16, 68)
	_inventory_panel.custom_minimum_size = Vector2(440, 470)
	_inventory_panel.visible = false
	add_child(_inventory_panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	_inventory_panel.add_child(layout)

	_inventory_summary = Label.new()
	layout.add_child(_inventory_summary)

	_inventory_grid = InventoryGridView.new()
	_inventory_grid.inventory = inventory
	layout.add_child(_inventory_grid)

	var controls := Label.new()
	controls.text = "Left click + drag: move item    Right click: discard item"
	layout.add_child(controls)

	var crafting_title := Label.new()
	crafting_title.text = "CRAFTING  |  C: First Aid  |  V: Pistol Ammo"
	layout.add_child(crafting_title)

	_recipe_label = Label.new()
	_recipe_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_recipe_label)


func _refresh_inventory() -> void:
	if inventory == null or _inventory_summary == null:
		return
	var occupied_cells := 0
	for item in inventory.items:
		var item_size: Vector2i = item["size"]
		occupied_cells += item_size.x * item_size.y
	_inventory_summary.text = "INVENTORY  |  %d/%d cells" % [
		occupied_cells,
		inventory.grid_width * inventory.grid_height
	]
	if _recipe_label != null:
		_recipe_label.text = "\n".join(crafting.get_recipe_names()) if crafting != null else "No recipes."


func _refresh_stats() -> void:
	if _stats_label == null:
		return
	var health_text := "HP --" if health == null else "HP %d/%d" % [roundi(health.current_health), roundi(health.max_health)]
	var weapon_text := "Unarmed" if weapons == null else "%s | Ammo %d" % [
		weapons.get_current_weapon_name(),
		weapons.get_current_ammunition()
	]
	_stats_label.text = "%s    %s" % [health_text, weapon_text]


func _update_status_label() -> void:
	if _status_label != null:
		_status_label.text = _status_message


func _on_item_added(item_id: StringName, quantity: int) -> void:
	show_status("Picked up %s x%d." % [String(item_id).replace("_", " "), quantity])


func _on_item_discarded(item_id: StringName, quantity: int) -> void:
	show_status("Discarded %s x%d." % [String(item_id).replace("_", " "), quantity])


func _on_health_changed(_current: float, _maximum: float) -> void:
	_refresh_stats()


func _on_weapon_changed(_weapon_name: String, _ammunition: int) -> void:
	_refresh_stats()
