# CMake minimum version.
cmake_minimum_required(VERSION 3.14)

# Cross compile toolchain for STM32.
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_CROSSCOMPILING 1)

# TOOLCHAIN EXTENSION
IF(WIN32)
    SET(TOOLCHAIN_EXT ".exe")
ELSE()
    SET(TOOLCHAIN_EXT "")
ENDIF()

set(GCC_VERSION "12.3.1")

# Path to toolchain binaries.
set(TOOLCHAIN_BIN "${CMAKE_CURRENT_LIST_DIR}/tools/bin")

# TARGET_TRIPLET
SET(TARGET_TRIPLET "arm-none-eabi")

# Absolute compiler & tools.
set(CMAKE_C_COMPILER   "${TOOLCHAIN_BIN}/${TARGET_TRIPLET}-gcc${TOOLCHAIN_EXT}" CACHE PATH "C compiler" FORCE)
set(CMAKE_CXX_COMPILER "${TOOLCHAIN_BIN}/${TARGET_TRIPLET}-g++${TOOLCHAIN_EXT}" CACHE PATH "C++ compiler" FORCE)
set(CMAKE_ASM_COMPILER "${TOOLCHAIN_BIN}/${TARGET_TRIPLET}-as${TOOLCHAIN_EXT}"  CACHE PATH "assembly compiler" FORCE)
set(CMAKE_AR           "${TOOLCHAIN_BIN}/${TARGET_TRIPLET}-ar${TOOLCHAIN_EXT}"  CACHE PATH "Archiver" FORCE)

# Prevent try_compile from creating executables during configure.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Platform specific compile flags.
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_COMMON_C_FLAGS "-Wall -Wno-error -std=c99 -pedantic")
set(CMAKE_PLATFORM_C_FLAGS "-mcpu=cortex-m33 -g3 -Og -ffunction-sections -fdata-sections -fstack-usage -fcyclomatic-complexity --specs=nano.specs -mfpu=fpv5-sp-d16 -mfloat-abi=hard -mthumb")
set(CMAKE_C_FLAGS "${CMAKE_COMMON_C_FLAGS} ${CMAKE_PLATFORM_C_FLAGS}")
