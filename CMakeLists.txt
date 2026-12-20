cmake_minimum_required(VERSION 3.26)

project(imgui-godot-native CXX)
include(FetchContent)
set(FETCHCONTENT_QUIT OFF)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

include(${CMAKE_SOURCE_DIR}/cmake/godotcpp.cmake)
include(${CMAKE_SOURCE_DIR}/cmake/freetype.cmake)
add_subdirectory(gdext)
