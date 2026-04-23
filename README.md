# Hello World Assembly Program

This is a simple "Hello World" program written in x86-64 assembly language using NASM syntax.

## Files

- `hello_world.asm` - The main assembly source code
- `build_and_run.bat` - Batch script to compile and run the program
- `README.md` - This instruction file

## Prerequisites

To compile and run this assembly program, you'll need:

1. **NASM (Netwide Assembler)** - Download from: https://www.nasm.us/
2. **GCC (GNU Compiler Collection)** - Usually comes with MinGW or can be installed via MSYS2
3. **Windows Command Prompt or PowerShell**

## How to Run

### Method 1: Using the batch script
1. Open Command Prompt or PowerShell in the project directory
2. Run: `build_and_run.bat`

### Method 2: Manual compilation
1. Assemble the program:
   ```
   nasm -f win64 hello_world.asm -o hello_world.obj
   ```

2. Link the object file:
   ```
   gcc hello_world.obj -o hello_world.exe
   ```

3. Run the executable:
   ```
   hello_world.exe
   ```

## Expected Output

The program should output:
```
Hello, World!
```

## Code Explanation

The assembly program consists of:

1. **Data Section** (`.data`):
   - Defines the message string "Hello, World!"
   - Calculates the message length

2. **Text Section** (`.text`):
   - Contains the main program logic
   - Uses system calls to write to stdout and exit

3. **System Calls**:
   - `sys_write` (rax=1): Writes the message to stdout
   - `sys_exit` (rax=60): Exits the program with status 0

## Learning Notes

This program demonstrates:
- Basic assembly syntax
- Data and text sections
- System calls
- Register usage (rax, rdi, rsi, rdx)
- String handling and length calculation
