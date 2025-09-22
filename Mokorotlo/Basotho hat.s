.data
prompt3: .asciz "Enter height n: "
star: .asciz "*"
newline3: .asciz "\n"

.text
.globl main

main:
    # Print prompt
    la a0, prompt3
    li a7, 4
    ecall
    
    # Read integer input
    li a7, 5
    ecall
    mv t0, a0          # Store input in t0 (n)
    
    # Initialize counters
    li t1, 1           # Outer loop counter (i = 1)
    
outer_loop:
    bgt t1, t0, exit_program  # If i > n, exit
    
    # Inner loop to print stars
    li t2, 1           # Inner loop counter (j = 1)
    
inner_loop:
    bgt t2, t1, end_inner  # If j > i, end inner loop
    
    la a0, star
    li a7, 4
    ecall
    
    addi t2, t2, 1     # j++
    j inner_loop
    
end_inner:
    # Print newline
    la a0, newline3
    li a7, 4
    ecall
    
    addi t1, t1, 1     # i++
    j outer_loop
    
exit_program:
    # Exit
    li a7, 10
    ecall