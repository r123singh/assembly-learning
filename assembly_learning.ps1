# Assembly Language Learning Tool (PowerShell)
# This script helps you learn assembly concepts through interactive examples

function Show-AssemblyBasics {
    Write-Host "=== Assembly Language Basics ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "1. Registers:" -ForegroundColor Yellow
    Write-Host "   AX, BX, CX, DX - General purpose registers"
    Write-Host "   SI, DI - Source and Destination Index"
    Write-Host "   SP, BP - Stack Pointer and Base Pointer"
    Write-Host ""
    
    Write-Host "2. Basic Instructions:" -ForegroundColor Yellow
    Write-Host "   MOV - Move data between registers/memory"
    Write-Host "   ADD - Add two values"
    Write-Host "   SUB - Subtract two values"
    Write-Host "   JMP - Jump to another instruction"
    Write-Host "   CMP - Compare two values"
    Write-Host ""
    
    Write-Host "3. Data Types:" -ForegroundColor Yellow
    Write-Host "   BYTE - 8 bits (0-255)"
    Write-Host "   WORD - 16 bits (0-65535)"
    Write-Host "   DWORD - 32 bits"
    Write-Host ""
}

function Show-HelloWorldExample {
    Write-Host "=== Hello World Assembly Example ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Here's how a Hello World program would look in assembly:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "; Data section" -ForegroundColor Gray
    Write-Host "section .data" -ForegroundColor White
    Write-Host "    message db 'Hello, World!', 0Ah" -ForegroundColor White
    Write-Host "    message_len equ `$ - message" -ForegroundColor White
    Write-Host ""
    Write-Host "; Code section" -ForegroundColor Gray
    Write-Host "section .text" -ForegroundColor White
    Write-Host "    global _start" -ForegroundColor White
    Write-Host ""
    Write-Host "_start:" -ForegroundColor White
    Write-Host "    ; System call to write" -ForegroundColor Gray
    Write-Host "    mov rax, 1          ; sys_write" -ForegroundColor White
    Write-Host "    mov rdi, 1          ; stdout" -ForegroundColor White
    Write-Host "    mov rsi, message    ; message pointer" -ForegroundColor White
    Write-Host "    mov rdx, message_len ; message length" -ForegroundColor White
    Write-Host "    syscall             ; invoke system call" -ForegroundColor White
    Write-Host ""
    Write-Host "    ; System call to exit" -ForegroundColor Gray
    Write-Host "    mov rax, 60         ; sys_exit" -ForegroundColor White
    Write-Host "    mov rdi, 0          ; exit status" -ForegroundColor White
    Write-Host "    syscall             ; invoke system call" -ForegroundColor White
    Write-Host ""
}

function Show-MathExample {
    Write-Host "=== Math Operations Example ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Here's how math operations work in assembly:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "; Load values into registers" -ForegroundColor Gray
    Write-Host "mov ax, 10        ; Load 10 into AX register" -ForegroundColor White
    Write-Host "mov bx, 5         ; Load 5 into BX register" -ForegroundColor White
    Write-Host ""
    Write-Host "; Perform addition" -ForegroundColor Gray
    Write-Host "add ax, bx        ; Add BX to AX (result: AX = 15)" -ForegroundColor White
    Write-Host ""
    Write-Host "; Perform subtraction" -ForegroundColor Gray
    Write-Host "sub ax, 3         ; Subtract 3 from AX (result: AX = 12)" -ForegroundColor White
    Write-Host ""
    Write-Host "; Store result" -ForegroundColor Gray
    Write-Host "mov [result], ax  ; Store AX value in memory location 'result'" -ForegroundColor White
    Write-Host ""
}

function Show-OnlineTools {
    Write-Host "=== Online Assembly Tools ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Since you don't have NASM/GCC installed, use these online tools:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Compiler Explorer (Godbolt):" -ForegroundColor Yellow
    Write-Host "   https://godbolt.org/" -ForegroundColor Blue
    Write-Host "   - Real-time assembly compilation" -ForegroundColor White
    Write-Host "   - Multiple architectures supported" -ForegroundColor White
    Write-Host ""
    Write-Host "2. OnlineGDB:" -ForegroundColor Yellow
    Write-Host "   https://www.onlinegdb.com/" -ForegroundColor Blue
    Write-Host "   - Online C/C++ compiler with assembly output" -ForegroundColor White
    Write-Host "   - Debugging capabilities" -ForegroundColor White
    Write-Host ""
    Write-Host "3. TutorialsPoint Assembly Compiler:" -ForegroundColor Yellow
    Write-Host "   https://www.tutorialspoint.com/compile_assembly_online.php" -ForegroundColor Blue
    Write-Host "   - Dedicated assembly compiler" -ForegroundColor White
    Write-Host "   - Simple interface for beginners" -ForegroundColor White
    Write-Host ""
}

function Show-InstallationGuide {
    Write-Host "=== Installation Guide ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "To install assembly tools on Windows:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Option 1: Install NASM and MinGW" -ForegroundColor Yellow
    Write-Host "1. Download NASM from: https://www.nasm.us/" -ForegroundColor White
    Write-Host "2. Install MinGW-w64 from: https://www.mingw-w64.org/" -ForegroundColor White
    Write-Host "3. Add both to your PATH environment variable" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Install Visual Studio Community" -ForegroundColor Yellow
    Write-Host "1. Download from: https://visualstudio.microsoft.com/" -ForegroundColor White
    Write-Host "2. Install with C++ development tools" -ForegroundColor White
    Write-Host "3. Use MASM (Microsoft Macro Assembler)" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 3: Use WSL (Windows Subsystem for Linux)" -ForegroundColor Yellow
    Write-Host "1. Install WSL from Microsoft Store" -ForegroundColor White
    Write-Host "2. Install Ubuntu or other Linux distribution" -ForegroundColor White
    Write-Host "3. Install NASM and GCC in Linux environment" -ForegroundColor White
    Write-Host ""
}

function Start-InteractiveLearning {
    Write-Host "=== Interactive Assembly Learning ===" -ForegroundColor Green
    Write-Host ""
    
    do {
        Write-Host ""
        Write-Host "Choose a topic to learn:" -ForegroundColor Cyan
        Write-Host "1. Assembly Basics" -ForegroundColor White
        Write-Host "2. Hello World Example" -ForegroundColor White
        Write-Host "3. Math Operations Example" -ForegroundColor White
        Write-Host "4. Online Tools" -ForegroundColor White
        Write-Host "5. Installation Guide" -ForegroundColor White
        Write-Host "6. Run Python Simulator" -ForegroundColor White
        Write-Host "0. Exit" -ForegroundColor White
        Write-Host ""
        
        $choice = Read-Host "Enter your choice (0-6)"
        
        switch ($choice) {
            "1" { Show-AssemblyBasics }
            "2" { Show-HelloWorldExample }
            "3" { Show-MathExample }
            "4" { Show-OnlineTools }
            "5" { Show-InstallationGuide }
            "6" { 
                Write-Host "Running Python Assembly Simulator..." -ForegroundColor Green
                if (Test-Path "assembly_simulator.py") {
                    python assembly_simulator.py
                } else {
                    Write-Host "Python simulator not found. Make sure assembly_simulator.py exists." -ForegroundColor Red
                }
            }
            "0" { 
                Write-Host "Goodbye! Happy learning!" -ForegroundColor Green
                break 
            }
            default { 
                Write-Host "Invalid choice. Please try again." -ForegroundColor Red 
            }
        }
        
        if ($choice -ne "0") {
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
        
    } while ($choice -ne "0")
}

# Main execution
Clear-Host
Write-Host "Assembly Language Learning Tool" -ForegroundColor Green
Write-Host "===============================" -ForegroundColor Green
Write-Host ""

Start-InteractiveLearning
