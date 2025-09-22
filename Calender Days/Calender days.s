.data
prompt4: .asciz "Enter day number (1-7): "
error_msg: .asciz "Error: Please enter a number between 1 and 7:\n"
day1: .asciz "Mantaha\n"      # Monday
day2: .asciz "Labobedi\n"     # Tuesday
day3: .asciz "Laboraro\n"     # Wednesday
day4: .asciz "Labone\n"       # Thursday
day5: .asciz "Labohlano\n"    # Friday
day6: .asciz "Moqebelo\n"     # Saturday
day7: .asciz "Sontaha\n"      # Sunday

.text
.globl main

main:
    # Print prompt
    la a0, prompt4
    li a7, 4
    ecall
    
    # Read integer input
    li a7, 5
    ecall
    mv t0, a0          # Store input in t0
    
    # Validate input (1-7)
    li t1, 1
    li t2, 7
    blt t0, t1, error
    bgt t0, t2, error
    
    # Determine day name using a jump table approach
    # Subtract 1 to create index (0-6)
    addi t0, t0, -1
    
    # Multiply index by 4 (size of word) to get byte offset
    slli t0, t0, 2
    
    # Load address of jump table
    la t1, day_table
    add t1, t1, t0
    
    # Load address of corresponding day string
    lw a0, 0(t1)
    
    # Print the day
    li a7, 4
    ecall
    j exit
    
error:
    la a0, error_msg
    li a7, 4
    ecall
    
exit:
    # Exit
    li a7, 10
    ecall

# Jump table with addresses of day strings
day_table:
    .word day1, day2, day3, day4, day5, day6, day7