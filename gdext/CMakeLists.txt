cmake_minimum_required(VERSION 3.26)

set(TARGET imgui-godot)

find_package(freetype CONFIG REQUIRED)

add_library(${TARGET} SHARED)
target_compile_features(${TARGET} PRIVATE cxx_std_20)
target_compile_definitions(${TARGET} PUBLIC
  IMGUI_USER_CONFIG="imconfig-godot.h"
  IMGUI_ENABLE_FREETYPE
  IGN_EXPORT
)

add_subdirectory(src)

target_sources(${TARGET} PRIVATE
  imgui/imgui.cpp
  imgui/imgui_demo.cpp
  imgui/imgui_draw.cpp
  imgui/imgui_tables.cpp
  imgui/imgui_widgets.cpp
  imgui/imgui.h
  imgui/misc/freetype/imgui_freetype.cpp
  imgui/misc/freetype/imgui_freetype.h
  include/imconfig-godot.h
  include/imgui-godot.h
  gen/imgui_bindings.gen.h
  gen/cimgui.cpp
  gen/cimgui.h
)

target_link_libraries(${TARGET} PUBLIC
  godot-cpp
  freetype
)

target_include_directories(${TARGET} PRIVATE src imgui gen PUBLIC include)
set_target_properties(${TARGET} PROPERTIES PUBLIC_HEADER "include/imconfig-godot.h;include/imgui-godot.h")
