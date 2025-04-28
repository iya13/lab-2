CXX = g++
CXXFLAGS = -std=c++17 -I.

all: lab.exe tests.exe

lab.exe: main.cpp UI.cpp
	$(CXX) $(CXXFLAGS) -o lab.exe main.cpp UI.cpp

tests.exe: tests.cpp
	$(CXX) $(CXXFLAGS) -o tests.exe tests.cpp

run: lab.exe
	.\lab.exe

test: tests.exe
	.\tests.exe

clean:
	del /Q lab.exe tests.exe