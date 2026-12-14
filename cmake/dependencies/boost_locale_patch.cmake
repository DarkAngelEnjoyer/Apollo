# Boost 1.89 Boost.Locale passes include/boost/locale.hpp to source_group(TREE .../include/boost/locale),
# which newer CMake (4.x) rejects. Drop that file from the TREE group; the next line in Boost's
# CMakeLists already groups it on its own. Run with: cmake -DBOOST_SRC=<boost source dir> -P this file
set(_file "${BOOST_SRC}/libs/locale/CMakeLists.txt")
if(NOT EXISTS "${_file}")
    return()
endif()
file(READ "${_file}" _content)
set(_marker "list(FILTER sources_inc EXCLUDE REGEX \"^src/\")")
set(_fix "list(FILTER sources_inc EXCLUDE REGEX \"boost/locale\\\\.hpp$\")")
string(FIND "${_content}" "${_fix}" _already)
if(_already EQUAL -1)
    string(REPLACE "${_marker}" "${_marker}\n${_fix}" _content "${_content}")
    file(WRITE "${_file}" "${_content}")
    message(STATUS "Patched Boost.Locale source_group for newer CMake")
endif()
