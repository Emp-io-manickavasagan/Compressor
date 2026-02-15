cmake_minimum_required(VERSION 3.16)
project(Compressor VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Static linking for portability
if(WIN32)
    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -static")
    set(CMAKE_FIND_LIBRARY_SUFFIXES ".a")
endif()

# Try Qt6 first, fallback to Qt5
find_package(Qt6 COMPONENTS Core Widgets QUIET)
if(NOT Qt6_FOUND)
    find_package(Qt5 COMPONENTS Core Widgets REQUIRED)
    set(QT_VERSION_MAJOR 5)
else()
    set(QT_VERSION_MAJOR 6)
endif()

# Find ZSTD - try pkg-config first, then manual search
find_package(PkgConfig QUIET)
if(PkgConfig_FOUND)
    pkg_check_modules(ZSTD libzstd)
endif()

if(NOT ZSTD_FOUND)
    # Manual search for ZSTD
    find_path(ZSTD_INCLUDE_DIR zstd.h
        PATHS ${CMAKE_SOURCE_DIR}/vendor/zstd/include
              /usr/include
              /usr/local/include
    )
    find_library(ZSTD_LIBRARY
        NAMES zstd libzstd zstd_static libzstd_static
        PATHS ${CMAKE_SOURCE_DIR}/vendor/zstd/lib
              /usr/lib
              /usr/local/lib
    )
    if(ZSTD_INCLUDE_DIR AND ZSTD_LIBRARY)
        set(ZSTD_FOUND TRUE)
        set(ZSTD_INCLUDE_DIRS ${ZSTD_INCLUDE_DIR})
        set(ZSTD_LIBRARIES ${ZSTD_LIBRARY})
    endif()
endif()

if(NOT ZSTD_FOUND)
    message(FATAL_ERROR "ZSTD library not found. Please install libzstd-dev or place it in vendor/zstd/")
endif()

add_executable(Compressor
    main.cpp
    compressor.cpp
    compressor.h
)

target_include_directories(Compressor PRIVATE ${ZSTD_INCLUDE_DIRS})

if(QT_VERSION_MAJOR EQUAL 6)
    target_link_libraries(Compressor
        Qt6::Core
        Qt6::Widgets
        ${ZSTD_LIBRARIES}
    )
else()
    target_link_libraries(Compressor
        Qt5::Core
        Qt5::Widgets
        ${ZSTD_LIBRARIES}
    )
endif()

# Windows specific settings
if(WIN32)
    target_link_libraries(Compressor -static-libgcc -static-libstdc++)
    set_target_properties(Compressor PROPERTIES WIN32_EXECUTABLE TRUE)
endif()

# Strip symbols for smaller binary
if(CMAKE_BUILD_TYPE STREQUAL "Release")
    if(UNIX)
        add_custom_command(TARGET Compressor POST_BUILD
            COMMAND strip $<TARGET_FILE:Compressor>
        )
    endif()
endif()
