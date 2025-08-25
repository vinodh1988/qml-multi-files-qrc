# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appMultiFiles_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appMultiFiles_autogen.dir\\ParseCache.txt"
  "appMultiFiles_autogen"
  )
endif()
