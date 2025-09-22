.data
prompt2: .asciz "Enter number of cattle: "
not_enough: .asciz "Not enough for bohali\n"
small_herd: .asciz "Small herd\n"
wealthy: .asciz "Wealthy cattle owner\n"

.text
.globl main

main:
    # Print prompt
    la a0, prompt2
    li a7, n  4
    ecall
    
    # Read integer input
    li a7, 5
    ecall
    mv t0, a0          # Store input in t0
    
    # Classify based on number of cattle
    li t1, 10          # Threshold for bohali
    li t2, 50          # Threshold for wealthy
    
    blt t0, t1, not_enough_label
    blt t0, t2, small_herd_label
    j wealthy_label
    
not_enough_label:
    la a0, not_enough
    j print_result
    
small_herd_label:
    la a0, small_herd
    j print_result
    
wealthy_label:
    la a0, wealthy
    
print_result:
    li a7, 4
    ecall
    
    # Exit
    li a7, 10
    ecall