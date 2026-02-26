# CMake minimum version.
cmake_minimum_required(VERSION 3.14)

# Cross compile toolchain for STM32.
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR rh850)
set(CMAKE_CROSSCOMPILING 1)

# Path to toolchain binaries.
set(TOOLCHAIN_BIN "${CMAKE_CURRENT_LIST_DIR}/V2.07.00/bin")

# Absolute compiler & tools.
set(CMAKE_C_COMPILER "${TOOLCHAIN_BIN}/ccrh.exe" CACHE PATH "C compiler" FORCE)
set(CMAKE_AR "${TOOLCHAIN_BIN}/rlink.exe" CACHE PATH "Archiver" FORCE)

# Prevent try_compile from creating executables during configure.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Platform specific compile flags.
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_COMMON_C_FLAGS "")
set(CMAKE_PLATFORM_C_FLAGS "-Xcpu=g3kh -Xreg_mode=22 -Xreserve_r2 -g -g_line -Onothing -lang=c99 -Xvolatile -Xpack=4 -Xfloat=soft -Xdbl_size=4 -Xcall_jump=32 -c -Xmsg_lang=english")
set(CMAKE_C_FLAGS "${CMAKE_COMMON_C_FLAGS} ${CMAKE_PLATFORM_C_FLAGS}")

# Renesas specific format requirements.
set(CMAKE_C_COMPILE_OBJECT "<CMAKE_C_COMPILER> <SOURCE> -o<OBJECT> <INCLUDES> <FLAGS> <DEFINES>")
set(CMAKE_C_CREATE_STATIC_LIBRARY "<CMAKE_AR> <LINK_FLAGS> <OBJECTS> -form=library=u -output=<TARGET>")
