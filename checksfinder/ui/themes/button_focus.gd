class_name WrappedButton extends Button

@export var inner: PanelContainer
@export var outer: ButtonWrapper
var inner_theme_normal: Theme = load("res://checksfinder/ui/themes/darkgreenborder_bottomright.tres")
var inner_theme_hover: Theme = load("res://checksfinder/ui/themes/darkgreenborder_topleft.tres")
var outer_theme_normal: Theme = load("res://checksfinder/ui/themes/lightgreenborder_topleft.tres")
var outer_theme_hover: Theme = load("res://checksfinder/ui/themes/lightgreenborder_bottomright.tres")

func _on_mouse_entered() -> void:
	if not disabled and outer.hover_enabled:
		inner.theme = inner_theme_hover
		outer.theme = outer_theme_hover

func _on_mouse_exited() -> void:
	inner.theme = inner_theme_normal
	outer.theme = outer_theme_normal
