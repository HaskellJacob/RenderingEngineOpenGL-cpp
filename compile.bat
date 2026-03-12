g++ ^
lib/glad-0.1.14a0/src/glad.c ^
src/main.cpp ^
-o src/main.exe ^
-Ilib/glfw-3.4/include ^
-Llib/glfw-3.4/lib-mingw-w64 ^
-Ilib/assimp-6.0.4/include ^
-Llib/assimp-6.0.4/lib ^
-Ilib/glad-0.1.14a0/include ^
-Ilib/glm-0.9.9.0/include ^
-Ilib/stb/include ^
-lglfw3 ^
-lopengl32 ^
-lgdi32 ^
-lassimp