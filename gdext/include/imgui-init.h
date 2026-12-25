#pragma once

#include <godot_cpp/godot.hpp>

namespace imgui::godot
{

void initialize( ::godot::ModuleInitializationLevel level );
void shutdown( ::godot::ModuleInitializationLevel level );

}  // namespace imgui::godot
