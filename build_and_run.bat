@echo off
echo Building and running Hello World Assembly program...

REM Assemble the program using NASM
nasm -f win64 hello_world.asm -o hello_world.obj

REM Link the object file to create executable
gcc hello_world.obj -o hello_world.exe

REM Run the executable
echo.
echo Running the program:
hello_world.exe

echo.
echo Program execution completed.
pause
