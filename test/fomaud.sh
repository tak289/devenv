#!/bin/bash
# Smoke test for the fomaud image: C, C++ (Boost, GoogleTest), CMake and Python.
set -euo pipefail
cd "$(mktemp -d)"

cat > hello.c <<'EOF'
#include <stdio.h>
int main(void) { puts("C works"); return 0; }
EOF
cat > hello.cpp <<'EOF'
#include <boost/log/trivial.hpp>
#include <iostream>
#include <vector>
int main() {
    std::vector<int> v{1, 2, 3};
    BOOST_LOG_TRIVIAL(info) << "Boost.Log works";
    std::cout << "C++ works, " << v.size() << " elements\n";
}
EOF
cat > hello_test.cpp <<'EOF'
#include <gtest/gtest.h>
TEST(Smoke, Works) { EXPECT_EQ(1 + 1, 2); }
EOF
cat > CMakeLists.txt <<'EOF'
cmake_minimum_required(VERSION 3.18)
project(smoke C CXX)
find_package(Boost REQUIRED COMPONENTS log)
find_package(GTest REQUIRED)
add_executable(hello_c hello.c)
add_executable(hello_cpp hello.cpp)
target_link_libraries(hello_cpp Boost::log)
add_executable(hello_test hello_test.cpp)
target_link_libraries(hello_test GTest::gtest_main)
EOF

# The course documentation uses "cmake .." followed by "make".
mkdir build && cd build
cmake .. > /dev/null
make
./hello_c
./hello_cpp
./hello_test
valgrind -q --error-exitcode=1 ./hello_c
gdb --version | head -1
doxygen --version
clang-format --version
ninja --version
[ "$(locale charmap)" = "UTF-8" ]

python3 - <<'EOF'
import importlib

MODULES = ["pandas", "numpy", "scipy", "jupyter", "matplotlib.pyplot", "networkx",
           "pyvis.network", "graphviz", "pygraphviz", "tkinter"]
for name in MODULES:
    importlib.import_module(name)

import pygraphviz
graph = pygraphviz.AGraph()
graph.add_edge("a", "b")
graph.draw("graph.png", prog="dot")

import graphviz
graphviz.Source("digraph { a -> b }").render("graph2", format="png")
print("Python works:", ", ".join(MODULES))
EOF
jupyter --version > /dev/null
