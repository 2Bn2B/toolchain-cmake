# CMake minimum version.
cmake_minimum_required(VERSION 3.14)

# Cross compile toolchain for Microchip.
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_CROSSCOMPILING 1)

# Path to toolchain binaries.
set(TOOLCHAIN_BIN "${CMAKE_CURRENT_LIST_DIR}/xc32/v4.60/bin")

# Absolute compiler & tools.
set(CMAKE_C_COMPILER "${TOOLCHAIN_BIN}/xc32-gcc.exe" CACHE PATH "C compiler" FORCE)
set(CMAKE_AR "${TOOLCHAIN_BIN}/xc32-ar.exe" CACHE PATH "Archiver" FORCE)

# Prevent try_compile from creating executables during configure.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Platform specific compile flags.
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_COMMON_C_FLAGS "-Wall -Werror -std=c99 -pedantic")
set(CMAKE_PLATFORM_C_FLAGS "-g -mprocessor=ATSAME51N20A -ffunction-sections -fdata-sections -O1 -fno-common")
set(CMAKE_C_FLAGS "${CMAKE_COMMON_C_FLAGS} ${CMAKE_PLATFORM_C_FLAGS}")
