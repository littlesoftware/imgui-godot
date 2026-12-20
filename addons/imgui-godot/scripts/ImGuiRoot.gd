extends Node

signal imgui_layout

func _enter_tree():
    if ClassDB.class_exists("ImGuiController"):
        add_child(ClassDB.instantiate("ImGuiController"))
