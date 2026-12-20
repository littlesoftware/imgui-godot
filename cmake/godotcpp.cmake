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
