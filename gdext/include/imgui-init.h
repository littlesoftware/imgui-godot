#pragma once

#include <godot_cpp/godot.hpp>

#ifdef _WIN32
    #ifdef IMGUI_GODOT_BUILD
        #define IGN_API __declspec(dllexport)
    #else
        #define IGN_API __declspec(dllimport)
    #endif
#else
    #define IGN_API __attribute__((visibility("default")))
#endif

namespace imgui::godot
{

IGN_API void initialize( ::godot::ModuleInitializationLevel level );
IGN_API void shutdown( ::godot::ModuleInitializationLevel level );

}  // namespace imgui::godot
