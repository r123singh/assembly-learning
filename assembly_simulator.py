#!/usr/bin/env python3
"""
Simple Assembly Language Simulator
This simulates basic assembly operations for learning purposes
"""

class AssemblySimulator:
    def __init__(self):
        self.registers = {
            'AX': 0, 'BX': 0, 'CX': 0, 'DX': 0,
            'SI': 0, 'DI': 0, 'SP': 0, 'BP': 0
        }
        self.memory = [0] * 1000  # Simple memory array
        self.program_counter = 0
        self.instructions = []
        
    def load_program(self, program):
        """Load assembly program into memory"""
        self.instructions = program.split('\n')
        self.program_counter = 0
        
    def execute_instruction(self, instruction):
        """Execute a single assembly instruction"""
        parts = instruction.strip().split()
        if not parts:
            return True
            
        opcode = parts[0].upper()
        
        if opcode == 'MOV':
            if len(parts) >= 3:
                dest = parts[1].upper()
                src = parts[2]
                if src.isdigit():
                    self.registers[dest] = int(src)
                elif src.upper() in self.registers:
                    self.registers[dest] = self.registers[src.upper()]
                    
        elif opcode == 'ADD':
            if len(parts) >= 3:
                dest = parts[1].upper()
                src = parts[2]
                if src.isdigit():
                    self.registers[dest] += int(src)
                elif src.upper() in self.registers:
                    self.registers[dest] += self.registers[src.upper()]
                    
        elif opcode == 'SUB':
            if len(parts) >= 3:
                dest = parts[1].upper()
                src = parts[2]
                if src.isdigit():
                    self.registers[dest] -= int(src)
                elif src.upper() in self.registers:
                    self.registers[dest] -= self.registers[src.upper()]
                    
        elif opcode == 'PRINT':
            if len(parts) >= 2:
                if parts[1].upper() in self.registers:
                    print(f"Register {parts[1].upper()}: {self.registers[parts[1].upper()]}")
                else:
                    print(parts[1])
                    
        elif opcode == 'HALT':
            return False
            
        return True
        
    def run(self):
        """Run the loaded program"""
        print("Starting Assembly Simulator...")
        print("=" * 40)
        
        while self.program_counter < len(self.instructions):
            instruction = self.instructions[self.program_counter]
            if instruction.strip():
                print(f"Executing: {instruction}")
                if not self.execute_instruction(instruction):
                    break
                self.print_registers()
                print("-" * 30)
            self.program_counter += 1
            
        print("Program completed!")
        
    def print_registers(self):
        """Print current register values"""
        print("Register Status:")
        for reg, value in self.registers.items():
            print(f"  {reg}: {value}")

def main():
    # Hello World equivalent program
    hello_world_program = """
    ; Hello World Assembly Program (Simulated)
    MOV AX, 72        ; Load ASCII 'H' into AX
    PRINT AX          ; Print the value
    MOV BX, 101       ; Load ASCII 'e' into BX  
    PRINT BX          ; Print the value
    MOV CX, 108       ; Load ASCII 'l' into CX
    PRINT CX          ; Print the value
    PRINT CX          ; Print 'l' again
    MOV DX, 111       ; Load ASCII 'o' into DX
    PRINT DX          ; Print the value
    HALT              ; End program
    """
    
    # Math operations program
    math_program = """
    ; Math Operations Program
    MOV AX, 10        ; Load 10 into AX
    MOV BX, 5         ; Load 5 into BX
    ADD AX, BX        ; Add BX to AX (AX = 15)
    PRINT AX          ; Print result
    SUB AX, 3         ; Subtract 3 from AX (AX = 12)
    PRINT AX          ; Print result
    HALT              ; End program
    """
    
    print("Assembly Language Simulator")
    print("=" * 40)
    print("Choose a program to run:")
    print("1. Hello World Program")
    print("2. Math Operations Program")
    print("3. Custom Program")
    
    choice = input("\nEnter your choice (1-3): ")
    
    simulator = AssemblySimulator()
    
    if choice == "1":
        simulator.load_program(hello_world_program)
    elif choice == "2":
        simulator.load_program(math_program)
    elif choice == "3":
        print("\nEnter your assembly program (type 'END' on a new line to finish):")
        custom_program = ""
        while True:
            line = input()
            if line.strip().upper() == 'END':
                break
            custom_program += line + "\n"
        simulator.load_program(custom_program)
    else:
        print("Invalid choice!")
        return
        
    simulator.run()

if __name__ == "__main__":
    main()
