# Grain Counting Program
# Calculates number of 20L containers (makokopo) and remainder from given liters

.text
    # Program entry point
    .globl main
main:
    # Input: number of liters (hardcoded for simplicity, can be modified to read input)
    li a0, 47          # Example: 47 liters of grain
    
    # Constants
    li t0, 20          # Makokopo size in liters
    
    # Calculate number of makokopo (quotient)
    div t1, a0, t0     # t1 = a0 / t0 (number of makokopo)
    
    # Calculate remainder
    rem t2, a0, t0     # t2 = a0 % t0 (remaining liters)
    
    # Store results for printing
    mv s0, t1          # Save number of makokopo
    mv s1, t2          # Save remainder
    
    # Print results
    # Print "Number of makokopo: "
    la a0, msg_makokopo
    li a7, 4           # System call for print string
    ecall
    
    # Print number of makokopo
    mv a0, s0
    li a7, 1           # System call for print integer
    ecall
    
    # Print newline
    la a0, newline
    li a7, 4
    ecall
    
    # Print "Remaining liters: "
    la a0, msg_remainder
    li a7, 4
    ecall
    
    # Print remainder
    mv a0, s1
    li a7, 1
    ecall
    
    # Print newline
    la a0, newline
    li a7, 4
    ecall
    
    # Exit program
    li a7, 10          # System call for exit
    ecall

.data
msg_makokopo:   .string "Number of makokopo: "
msg_remainder:  .string "Remaining liters: "
newline:        .string "\n"