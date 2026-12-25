cmake_minimum_required(VERSION 3.26)

set(TARGET imgui-godot)

find_package(freetype CONFIG REQUIRED)

# generate gen files
find_package(Python3 REQUIRED COMPONENTS Interpreter)

set(VENV_DIR "${CMAKE_CURRENT_BINARY_DIR}/.venv")
if(WIN32)
    set(VENV_PYTHON "${VENV_DIR}/Scripts/python.exe")
else()
    set(VENV_PYTHON "${VENV_DIR}/bin/python")
endif()

if(NOT EXISTS "${VENV_PYTHON}")
    execute_process(
        COMMAND ${Python3_EXECUTABLE} -m venv "${VENV_DIR}"
        COMMAND_ERROR_IS_FATAL ANY
    )

    execute_process(
        COMMAND "${VENV_PYTHON}" -m pip install ply
        COMMAND_ERROR_IS_FATAL ANY
    )
endif()

if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/gen/imgui_bindings.gen.h")
    execute_process(
        COMMAND ${CMAKE_COMMAND} -E env
            "PATH=${VENV_DIR}/bin:$ENV{PATH}"
            "${VENV_PYTHON}" scripts/gds_bindings.py
        WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}"
        COMMAND_ERROR_IS_FATAL ANY
    )
endif()

# add library
add_library(${TARGET} STATIC)
target_compile_features(${TARGET} PRIVATE cxx_std_20)
target_compile_definitions(${TARGET} PUBLIC
  IMGUI_USER_CONFIG="imconfig-godot.h"
  IMGUI_ENABLE_FREETYPE
  PRIVATE IMGUI_GODOT_BUILD
  PRIVATE IGN_EXPORT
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

target_include_directories(${TARGET} PRIVATE src gen PUBLIC include imgui)
set_target_properties(${TARGET} PROPERTIES PUBLIC_HEADER "include/imconfig-godot.h;include/imgui-godot.h")
