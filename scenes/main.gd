extends Node2D

func _ready() -> void:
	$AreaManager.current_location = $Overworld
	$AreaManager.player = $Link
