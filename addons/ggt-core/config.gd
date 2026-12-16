extends Resource

@export_group("Transitions")
## Pauses the scene tree during a graphical transition. Note: this
## prevents _process() being called during graphical transitions until
## [signal GGT.scene_transition_finished] is called.
## You still can prepare the whole scene in the new _ready() method of the root node of the
## loaded scene.
@export var pause_scenes_on_transitions = true

## When [member pause_scenes_on_transitions] is enabled, un-pauses the scene tree
## as soon as the transition-out animation starts, instead of waiting for it to finish.
## This lets the new scene start running while it fades in.
@export var unpause_on_transition_out_start = false

## Marks every input as handled during graphical transitions.
## This avoids user misclick (mis-interact) with game elements.
@export var prevent_input_on_transitions = true

## Transition grace time.
@export_range(0.0, 3000.0, 50.0) var transitions_minimum_duration_ms = 300.0

@export_group("Scenes")
@export_range(0, 10, 1) var max_history_length = 5
