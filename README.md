# Dear ImGui plugin for Godot 4

![](https://img.shields.io/static/v1?label=Godot&message=4.6&color=blue&logo=godotengine)

![](https://github.com/pkdawson/imgui-godot/actions/workflows/godot.yml/badge.svg)

![screenshot](doc/screenshot.png)

[Dear ImGui](https://github.com/ocornut/imgui) is a popular library for rapidly building tools for debugging and development. This project allows you to use ImGui in Godot c++ GDExtension and GDScript.

After installing the library, usage is as simple as this:

```c++
void MyNode::_ready()
{
  ::ImGui::Godot::Connect( callable_mp( this, &MyNode::onDrawGui ) );
}

void MyNode::onDrawGui()
{
  ImGui::Begin( "My window" );
  ImGui::Text( "Hello from C++" );
  ImGui::End();
}
```

```gdscript
extends Node

func _ready():
  ImGuiGD.Connect(_draw_gui)

func _draw_gui():
    ImGui.Begin("My Window")
    ImGui.Text("hello from GDScript")
    ImGui.End()
```

## Getting Started

1. Via cmake FetchContent with git clone

2. Copy addons to you project

3. Need add godot-cpp. You can do it via cmake
```cmake
FetchContent_Declare(
  godotcpp
  GIT_REPOSITORY https://github.com/godotengine/godot-cpp.git
  GIT_TAG 10.0.0-rc1
  GIT_PROGRESS TRUE
)
set(GODOTCPP_USE_HOT_RELOAD ON CACHE BOOL "" FORCE)
set(GODOTCPP_ENABLE_TESTING OFF CACHE BOOL "" FORCE)

if(MSVC)
  set(GODOTCPP_TARGET "$<IF:$<CONFIG:Debug>,template_debug,template_release>" CACHE STRING "" FORCE)
else()
  if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    set(GODOTCPP_TARGET template_debug CACHE STRING "" FORCE)
  else()
    set(GODOTCPP_TARGET template_release CACHE STRING "" FORCE)
  endif()
endif()

FetchContent_MakeAvailable(godotcpp)
```

4. Need add freetype dependency. You can use conanfile.txt
```txt
[requires]
freetype/2.15.0
```

5. You can build library via cmake (debug version)
```bash
conan install . --build=missing -s build_type=Debug -o *:shared=False
cmake --preset conan-debug
cmake --build --preset conan-debug
```

6. Add initialize and uninitialize ImGui library in registry types
```cpp
...
#include <imgui-init.h>

void initializeGameModule( ModuleInitializationLevel level )
{
  ::imgui::godot::initialize( level );
  if( level != godot::MODULE_INITIALIZATION_LEVEL_SCENE )
    return;
  ...
}

void terminatorGameModule( ModuleInitializationLevel level )
{
  ::imgui::godot::shutdown( level );
  if( level != godot::MODULE_INITIALIZATION_LEVEL_SCENE )
    return;
}
```

## Usage

For enable ImGui in your project you need add node scene
res://addons/imgui-godot/data/ImGuiRoot.tscn in autoload in Project Settings.
Or add autoload in initialize code in c++
```c++
if( level == godot::MODULE_INITIALIZATION_LEVEL_SCENE &&
  !godot::Engine::get_singleton()->is_editor_hint() )
{
    godot::ProjectSettings::get_singleton()->set_setting(
        "autoload/ImGuiRoot",
        "*res://addons/imgui-godot/data/ImGuiRoot.tscn" );
}
```

### Signals

You can also connect to the `imgui_layout` signal, and use ImGui in the method which handles that signal. This is strongly recommended if you're using process thread groups in Godot 4.1 or later.

```gdscript
ImGuiGD.Connect(OnImGuiLayout);
```

### Widgets

These methods should only be called within `_Process` or an `imgui_layout` callback.

`Image` and `ImageButton` are simple wrappers for your convenience.

`SubViewport` displays an interactive viewport which receives input events. Be sure to change your SubViewport's `Update Mode` to **Always**.

### ImGuiGD

This is the rest of the public API. You typically won't need to call any of these methods directly.

## Credits

Code written by Patrick Dawson and contributors, released under the MIT license

Modifyed fork by Alfa Red

Godot Logo (C) Andrea Calabró, distributed under the terms of the Creative Commons Attribution 4.0 International License (CC-BY-4.0 International) <https://creativecommons.org/licenses/by/4.0/>

Hack font distributed under the [MIT license](https://github.com/source-foundry/Hack/blob/master/LICENSE.md)

M PLUS 2 font licensed under the SIL Open Font License, Version 1.1.

3D scene demo borrowed from [godot-demo-projects](https://github.com/godotengine/godot-demo-projects/tree/master/viewport/gui_in_3d)

This plugin's functionality relies heavily on [ImGui.NET](https://github.com/ImGuiNET/ImGui.NET) by Eric Mellino
