cmake_minimum_required(VERSION 3.20)
project(wind_waker C CXX ASM)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
add_compile_options("-fmacro-prefix-map=${CMAKE_SOURCE_DIR}/=")

set(GC_RECOMP_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/gc-recomp" CACHE PATH "gc-recomp checkout")
set(GC_RECOMPILER "" CACHE FILEPATH "Host gcrecomp for cross builds")
if(GC_RECOMPILER)
    set(GC_BUILD_RECOMPILER OFF CACHE BOOL "" FORCE)
endif()
set(GC_TESTS OFF CACHE BOOL "" FORCE)
set(GC_FRONTEND ON CACHE BOOL "" FORCE)
set(GC_BACKEND ON CACHE BOOL "" FORCE)
set(STARLET_GLES ON CACHE BOOL "" FORCE)
add_subdirectory("${GC_RECOMP_DIR}" gc-recomp)

add_executable(ww src/main.cpp)
target_link_libraries(ww PRIVATE gcrt_frontend)
set_target_properties(ww PROPERTIES ENABLE_EXPORTS ON)

# The translator's inputs sit next to the binary, as in the port folder.
foreach(file GZLE01.symbols.txt GZLE01.cfg)
    configure_file("${CMAKE_CURRENT_SOURCE_DIR}/config/${file}" "${CMAKE_CURRENT_BINARY_DIR}/${file}" COPYONLY)
endforeach()
