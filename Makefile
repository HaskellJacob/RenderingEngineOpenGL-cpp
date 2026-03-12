CXX = g++
SRC_DIR = src

all: compile

.PHONY: clean run compile install-dll

compile:
	$(CXX) \
	lib/glad-0.1.14a0/src/glad.c \
	$(SRC_DIR)/main.cpp \
	-o $(SRC_DIR)/main.exe \
	-Ilib/glfw-3.4/include \
	-Llib/glfw-3.4/lib-mingw-w64 \
	-Ilib/assimp-6.0.4/include \
	-Llib/assimp-6.0.4/lib \
	-Ilib/glad-0.1.14a0/include \
	-Ilib/glm-0.9.9.0/include \
	-Ilib/stb/include \
	-lglfw3 \
	-lopengl32 \
	-lgdi32 \
	-lassimp

install-dll:
	mklink /H "$(SRC_DIR)/libassimp-6.dll" "lib/assimp-6.0.4/bin/libassimp-6.dll"

run:
	cd $(SRC_DIR) && main.exe

clean:
	del $(SRC_DIR)/libassimp-6.dll $(SRC_DIR)/main.exe